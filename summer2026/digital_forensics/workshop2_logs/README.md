# Operation DEAD RECKONING II — Log Analysis & Incident Timeline

> **Classification:** CipherWatch Intelligence — DFIR Cell  
> **Case:** CW-2026-0529-AEGIS  
> **Difficulty:** Beginner–Intermediate  
> **Estimated Time:** 2–3 hours

---

## Mission Brief

AEGIS Energy's security team noticed unusual outbound traffic at 03:17 UTC. By the time
they isolated the server, the attacker was gone. No GUI-based SIEM. No Splunk license.
Just raw log files preserved before the machine was shut down.

Your job: read the tea leaves. Five log files. One attack chain.
Reconstruct what happened, when, and how.

This is what 80% of real incident response actually looks like — a text editor,
`grep`, and the patience to read every line.

---

## Learning Objectives

By the end of this workshop you will:

- Parse Linux authentication logs to identify brute force and successful logins
- Read Apache access logs and recognize SQLi patterns by URL signature
- Correlate events across multiple log sources into a unified timeline
- Extract indicators of compromise (IoCs): attacker IP, timestamps, payloads
- Write a structured incident timeline report (the format investigators actually use)

---

## Setup

```bash
cd summer2026/digital_forensics/workshop2_logs/
vagrant up
vagrant ssh
```

Provision takes ~1 minute. Evidence logs land at `/evidence/logs/`.

```bash
ls -la /evidence/logs/
```

---

## Background: Log Analysis Fundamentals

### Log Types Available

| File | Contents |
|---|---|
| `auth.log` | SSH logins, sudo commands, PAM events |
| `apache2/access.log` | Every HTTP request to the web server |
| `connections.log` | Egress (outbound) TCP/UDP connections |
| `crontab.bak` | Recovered root crontab |
| `bash_history.recovered` | Root's bash command history during attacker session |

### Core CLI Tools for This Lab

```bash
grep 'pattern' file                          # filter lines by pattern
grep -c 'pattern' file                       # count matching lines
grep -n 'pattern' file                       # show line numbers
awk '{print $1}' file                        # print first field
awk -F'[: ]' '{print $1, $2, $3, $4}' file  # custom delimiter
sort file                                    # sort lines
sort | uniq -c | sort -rn                    # count + rank occurrences
cut -d' ' -f1-4 file                         # cut first 4 fields by space
sed 's/pattern/replacement/g' file           # find and replace
```

---

## Part 1 — Identify the Attacker

Start with `auth.log`. Your first goal: find out who was knocking on the door
and when they got in.

```bash
# How many failed SSH attempts total?
grep "Failed password" /evidence/logs/auth.log | wc -l

# Which source IP had the most failures?
grep "Failed password" /evidence/logs/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn

# When did the brute force start?
grep "Failed password" /evidence/logs/auth.log | head -1

# Find the successful login — what account? when?
grep "Accepted password" /evidence/logs/auth.log
```

> **FLAG 1:** What is the attacker's source IP address?

---

## Part 2 — Pinpoint the Breach

Knowing who and knowing when are different things. Find the **exact timestamp** of the
first successful authentication.

```bash
grep "Accepted password" /evidence/logs/auth.log
```

The timestamp format in auth.log is: `Mon DD HH:MM:SS`

> **FLAG 2:** What is the timestamp of the first successful SSH login?
> Report as: `YYYY-MM-DD HH:MM:SS UTC` (infer the year from context)

---

## Part 3 — Privilege Escalation

After getting in as `www-data`, the attacker needed root. Find out how they did it.

```bash
# Find sudo usage in auth.log
grep "sudo" /evidence/logs/auth.log

# Find the exact command used for escalation
grep "COMMAND=" /evidence/logs/auth.log
```

The `sudo` log format: `USER : TTY=... ; PWD=... ; USER=root ; COMMAND=<command>`

> **FLAG 3:** What command did the attacker use to escalate to root?
> Report the full `COMMAND=` value.

---

## Part 4 — Persistence Mechanism

Attackers don't rely on a single foothold. They plant something that survives reboots.
Check two sources: `auth.log` and `crontab.bak`.

```bash
# Find cron activity in auth.log
grep -i "cron\|sysupd" /evidence/logs/auth.log

# Examine the recovered crontab
cat /evidence/logs/crontab.bak

# What command is being run by cron?
grep -v "^#" /evidence/logs/crontab.bak | grep -v "^$"
```

> **FLAG 4:** What is the persistence payload planted by the attacker in the crontab?
> Report the exact command field (everything after the time spec and `root`).

---

## Part 5 — Exfiltration

The final question every CISO asks: "What did they take, and where did it go?"
Cross-reference the Apache log and the connection log.

```bash
# Find the large outbound data transfer in Apache
grep "POST" /evidence/logs/apache2/access.log
# Note the size of the POST response

# Find corresponding egress connections
grep "185.220.101.47" /evidence/logs/connections.log

# Look for the largest transfer
awk '{print $8, $5, $6, $7}' /evidence/logs/connections.log | sort -k1 -rn
```

Also examine what the attacker staged for exfiltration:
```bash
grep "curl\|tar\|dump\|exfil" /evidence/logs/bash_history.recovered
```

> **FLAG 5:** What is the exfiltration destination in the format `IP:PORT`?
> What was transferred? (List the filenames from bash_history)

---

## Part 6 — Build the Full Timeline

Using all five log sources, build a chronological attack timeline.
Save your work to `/home/vagrant/workspace/reports/timeline.md`.

Use this structure:

```
TIMESTAMP (UTC)       SOURCE         EVENT
─────────────────────────────────────────────────────────────────────
2026-05-29 02:14:07   auth.log       [description of event]
2026-05-29 02:47:22   auth.log       [description of event]
...
```

**At minimum, your timeline must include:**
- Start of brute force
- Successful SSH login
- Privilege escalation
- First cron beacon
- Persistence installation
- SQL injection start
- Data exfiltration

---

## Submission Requirements

1. **Flags 1–5** with the exact values
2. **Complete timeline** (at least 7 events, timestamped)
3. **Command log** — every `grep`, `awk`, `sort` command you ran
4. **IoC Summary** — one-paragraph threat intelligence summary:
   - Attacker IP
   - Tools used (infer from User-Agent strings, filenames)
   - Data compromised
   - Estimated dwell time (first touch → last seen)
5. **Recommendations** — two specific remediation steps

**Oral Defense:** Be ready to explain:
- How did you distinguish legitimate traffic from attacker traffic in the Apache log?
- What is an IoC? Name three from this investigation.
- Why is `bash_history` not a reliable primary source of evidence?
- How does cron-based persistence survive a manual session logout?

---

## Tool Quick Reference

```bash
# Log parsing essentials
grep "pattern" file
grep -v "pattern" file                # invert match
grep -E "pat1|pat2" file              # regex OR
awk '{print $N}' file                 # print field N
awk -F: '{print $1}' file             # custom separator
sort -k2 -n file                      # sort by field 2 numerically
sort | uniq -c | sort -rn             # frequency count
cut -d' ' -f1,2,3 file               # cut fields 1-3
wc -l file                            # count lines
head -n 20 file                       # first 20 lines
tail -n 20 file                       # last 20 lines

# Timestamp manipulation
date -d "May 29 02:47:22" +"%Y-%m-%dT%H:%M:%SZ"  # convert format

# Build a combined timeline from multiple files
cat /evidence/logs/auth.log /evidence/logs/connections.log | sort | grep "185.220"
```
