# Operation DEAD RECKONING — Digital Forensics Module

> "Dead reckoning: the process of calculating your current position based on a known past position,
> advancing it using known speed, course, and elapsed time. A navigator who can't see the stars
> doesn't give up — they reason from what they know."
>
> — CipherWatch Intelligence, Forensics Division Onboarding Packet

---

## Mission Context

The breaches are behind you. HOLLOW POINT exposed VITALIS Healthcare. NIGHTCRAWLER dismantled
AEGIS Energy. The Red Team did their job — too well.

Now someone has to answer the question every board room, every federal regulator, and every
insurance underwriter is screaming: **What exactly happened?**

CipherWatch has activated its Digital Forensics & Incident Response (DFIR) cell.
You are no longer the attacker. You are the investigator standing over the wreckage,
trying to reconstruct events that someone else tried to erase.

Three evidence packages. Three crime scenes. Your job is to build the timeline.

---

## Module Structure

| Workshop | Code Name | Topic | Difficulty |
|---|---|---|---|
| 1 | DEAD RECKONING I | Disk & Filesystem Forensics | Beginner |
| 2 | DEAD RECKONING II | Log Analysis & Incident Timeline | Beginner–Intermediate |
| 3 | DEAD RECKONING III | Memory Forensics | Intermediate |

Each workshop is **self-contained** — no fixed schedule slot. Recommended order: I → II → III,
since concepts build on each other. Can be assigned independently.

---

## Prerequisites

- Comfortable with Linux CLI (grep, find, awk, sort, pipes)
- Understanding of filesystems (inodes, blocks, ext4 basics)
- Have completed Lab 8 (Firewall) or equivalent — you understand logs
- A working Vagrant + VirtualBox installation on your host machine

---

## Ethical Forensics Principles

Before you touch any evidence, internalize these rules. Forensics done wrong destroys cases,
gets people fired, and occasionally lands investigators in legal jeopardy.

### The Golden Rules

1. **Never work on original evidence.** Always make a forensic copy (image) first.
   The original stays sealed, hashed, and untouched.

2. **Hash everything.** SHA256 the evidence before and after. If hashes differ, your
   analysis is inadmissible and your chain of custody is broken.

3. **Document every command.** A court will ask "what did you do, and in what order?"
   Keep a timestamped log (script(1) is your friend).

4. **Volatile first.** RAM disappears on power-off. Network connections reset.
   Running processes die. Capture volatile evidence before anything else.

5. **Write-blockers in the real world.** Physical forensics uses hardware write-blockers
   to prevent any writes to the evidence drive. In these labs, we mount images read-only.

6. **Chain of custody.** Every person who touches evidence must be logged.
   Time, who, what, why. This module uses a simulated chain-of-custody form
   in each submission template.

---

## Tool Installation Reference

All tools are pre-installed by each workshop's `provision.sh`. This section is a reference
for your personal Kali/ParrotOS setup.

```bash
# Workshop 1 — Disk Forensics
sudo apt-get install -y sleuthkit foremost libimage-exiftool-perl

# Workshop 2 — Log Analysis
# All tools are built into any Linux distro (grep, awk, sort, uniq, cut, sed)

# Workshop 3 — Memory Forensics
pip3 install volatility3
wget https://github.com/microsoft/avml/releases/download/v0.14.0/avml \
     -O /usr/local/bin/avml && chmod +x /usr/local/bin/avml
```

---

## The CipherWatch DFIR Workflow

```
NOTIFICATION          TRIAGE              ACQUISITION         ANALYSIS
     │                  │                     │                   │
Breach detected ──► Scope assessment ──► Image disk/RAM ──► Examine artifacts
                   Preserve volatile       Hash everything    Build timeline
                   Isolate system          Chain of custody   Write report
```

This module covers the **Acquisition** and **Analysis** phases. You won't be responding
to live incidents — the systems have already been imaged. Your job is the examination.

---

## Submission

Each workshop has its own `grading/` folder with:
- `rubric.md` — point breakdown (instructor-only)
- `solution.md` — full walkthrough (instructor-only)

Student deliverables are defined in each workshop's `README.md`.
All workshops require an **oral defense** — be ready to explain every command you ran.
