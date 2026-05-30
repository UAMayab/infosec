# DEAD RECKONING II — Grading Rubric

**Total Points: 100 + 15 bonus**

---

## Flags (50 points)

| Flag | Answer | Points |
|---|---|---|
| FLAG 1 | `185.220.101.47` | 10 |
| FLAG 2 | `2026-05-29 02:47:22 UTC` | 10 |
| FLAG 3 | `/usr/bin/python3 -c import os; os.system("/bin/bash")` | 10 |
| FLAG 4 | `/tmp/.sysupd -q 2>/dev/null` | 10 |
| FLAG 5 | `185.220.101.47:8443` — transferred: `aegis_grid_full.sql`, `/etc/passwd`, `/etc/shadow`, `.env` | 10 |

---

## Timeline (20 points)

| Criterion | Points |
|---|---|
| At least 7 timestamped events, chronologically ordered | 10 |
| Events drawn from at least 3 different log files | 5 |
| Correct source column (auth.log vs apache2 vs connections) | 5 |

**Expected timeline events (minimum):**
1. `02:14:07` — SSH brute force begins (auth.log)
2. `02:47:22` — First successful SSH login as www-data (auth.log)
3. `02:49:15` — Privilege escalation via sudo python3 (auth.log)
4. `02:53:41` — First cron beacon execution (auth.log)
5. `03:01:22` — Backdoor downloader runs via curl (connections.log)
6. `03:14:55` — SQLi attack begins on /api/grid-readings (apache2/access.log)
7. `03:17:22` — Data exfiltration POST 3.2MB (apache2/access.log + connections.log)

---

## IoC Summary & Recommendations (20 points)

| Criterion | Points |
|---|---|
| Correctly identifies attacker IP as primary IoC | 5 |
| Names ≥2 tools used by attacker (Nikto, python-requests, nc, curl) | 5 |
| Estimates dwell time correctly (~1 hour from 02:14 to 03:22) | 5 |
| Two specific, actionable remediation steps | 5 |

---

## Command Log (10 points)

| Criterion | Points |
|---|---|
| All grep/awk commands shown (not just results) | 5 |
| Commands are reproducible (not vague like "searched auth.log") | 5 |

---

## Oral Defense (pass/fail gate)

Must answer 3 of 4 correctly:
1. How did you distinguish legitimate traffic from attacker traffic in the Apache log? (User-Agent `Nikto/2.1.6` + `python-requests` vs `Mozilla/5.0`)
2. What is an IoC? Name three from this investigation. (IP, User-Agent, filename `/tmp/.sysupd`, URL patterns)
3. Why is `bash_history` unreliable as primary evidence? (`history -c` can clear it; attacker cleared it at the end)
4. How does cron persistence survive a session logout? (cron is managed by the cron daemon, independent of interactive sessions)

---

## Bonus (15 points)

- +5: Student identifies Nikto scan User-Agent in Apache log and correlates it to the same attacker IP
- +5: Student calculates exact exfil data size from connections.log (`18441000` bytes = ~17.6MB on the largest transfer)
- +5: Student notes `history -c` in bash_history and explains anti-forensics implication

---

## Common Mistakes

- Reporting timestamp as `02:47` without seconds — wrong (exact format matters in incident reports)
- Confusing the cron payload (`/tmp/.sysupd -q`) with the curl download command that installed it
- Missing the `bash_history.recovered` file as a corroborating source for exfil details
- Treating bash_history as authoritative without noting that the attacker ran `history -c`
