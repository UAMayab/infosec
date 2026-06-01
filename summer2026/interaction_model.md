# CipherWatch Intelligence — 1-Student CEH Interaction Model

**Instructor reference — not distributed to the student**

This document defines the week-to-week interaction cadence for a single-student delivery of the Summer 2026 course. The peer-accountability layer present in a group cohort is replaced by a 1-on-1 operator mentorship structure. The framing is intentional: this is not a course — it is a 5-week junior analyst probationary assessment at CipherWatch Intelligence.

---

## Daily Research Block (3 hours)

The student maintains a **Field Notes Log** — a private Git repo with daily markdown commits. Commit *timestamps* matter as much as content. Back-loaded commits (everything pushed Friday night) are flagged directly in The Brief.

| Phase | Time | Activity |
|---|---|---|
| **A — Domain Read** | 60 min | CEH slides for the day → two deliverables: (1) one "explain it to a 10-year-old" paragraph on the core concept, (2) one question that cannot be answered by re-reading the same chapter |
| **B — Tool / CVE / DEFCON** | 75 min | Instructor-assigned task — specific, not open-ended. DEFCON talks are assigned with a written deliverable, not suggested for browsing. Examples below. |
| **C — Pre-Position** | 45 min | Prep for the next oral interaction. Before The Brief: verbal summary rehearsal. Before The Debrief: Incident Report draft. On "dead" days: lab work or CTF practice. |

**Daily Field Notes entry must include:**
- Date and domain covered
- Phase A unanswerable question + student's own answer by end of day
- One tool observation or CVE finding
- Self-assessment 1–5 on clarity
- Blocker flag — blank or a description of what they're stuck on (see Escalation)

---

## Two Oral Interaction Formats

### THE BRIEF — Every Monday, 30 minutes

**Concept:** Student reports to the operational commander before a mission week. No slides. No notes during delivery.

**Student prep (Phase C on Friday and weekend):**
Verbal 3-5 min summary covering:
1. What they learned last week (3 bullets max — compression is the skill)
2. What they expect this week's lab to require technically
3. One open intelligence question they're bringing into the week

**Instructor role:**
- Min 0–15: Silent listener only
- Min 15–30: Socratic cross-examination on one claim the student made — pick an unexpected one, never the obvious one. Push for mechanistic explanation: "Walk me through exactly how."
- If the student cannot answer: assign a **"verify by Wednesday"** task — a specific write-up due before the Debrief

**What's evaluated:** Compression ability, mechanistic depth, anticipatory thinking.

---

### THE DEBRIEF — Every Thursday, 45–60 minutes

**Concept:** Post-operation review of the week's lab. Instructor plays either a defender analyzing what the student did, or a more senior red teamer with a different approach.

**Student prep:** One-page Incident Report committed to their Field Notes repo at least 2 hours before the session:
- Objective
- Approach taken (tools, sequence, decisions)
- What failed or surprised them
- What a defender would have seen (log entries, IDS alerts, anomalies)
- One thing they would do differently

**Instructor role:**
- Min 0–10: Student walks the report verbally, instructor silent
- Min 10–35: Adversarial cross-examination on what the student *did not* highlight. The rotation principle: read the report beforehand and identify one element mentioned in passing — go there first. "You mentioned your first attempt failed in one sentence. Walk me through that."
- Min 35–60: **Blue Team Flip** — student defends the target. "You're the SOC analyst. The attacker did exactly what you just did. What's your detection strategy?"

**What's evaluated:** Operational understanding vs. tool-running, defender awareness, intellectual honesty about failure.

---

## Weekly Cadence

```
MONDAY
  THE BRIEF (30 min)
  Student: Phase A/B/C on weekly domain reading
  Instructor: reviews weekend Field Notes commits, assigns specific
              CVE/DEFCON content for the week

TUESDAY
  Student: Phase A (domain read) + Phase B (CVE/tool) + lab env setup
  Instructor: async log review; respond only to blocker flags

WEDNESDAY
  Student: primary lab execution — document every command run
  Instructor: available for escalation; prepares Debrief cross-examination
              based on lab design

THURSDAY
  Student: lab complete + Incident Report submitted by 2pm
  THE DEBRIEF (45–60 min)
  Instructor: post-debrief, assign one "verify by next Brief" follow-up
              if a knowledge gap was exposed

FRIDAY
  Student: Phase A (next week's domain, light read)
           Phase B (next week's tool stack)
           Phase C (close open loops, final Field Notes commit)
           Digital Forensics Workshop (Weeks 2, 3, 4)
  Instructor: review week's log arc, prepare Monday's cross-examination thread
```

**Lab due date alignment:** Labs are operationally complete by Thursday 2pm. Final submission/docs go to Friday EOD. Never be in fix-it mode during the Debrief.

---

## CEH Domain Pacing

| Week | Primary CEH Domains | Lab | Phase B / DEFCON Anchor |
|---|---|---|---|
| 1 | Footprinting (D2), Scanning (D3), Enumeration (D4) | Lab 0 | OSINT automation talk |
| 2 | System Hacking (D5), Web Server (D12), Web App (D13) | Lab 7 + Lab 9 HOLLOW POINT | Credential stuffing / password spray talk |
| 3 | Sniffing (D8), IDS/Evasion (D11), Session Hijacking (D9) | Lab 8 + Midterm IRON CURTAIN | Snort evasion / IDS bypass talk |
| 4 | Wireless Networks (D15), Cryptography (D20) | Lab 11 OPEN AIR + Lab 12 LAST TRANSMISSION | WPA2 PMKID attack; TLS downgrade talk |
| 5 | Integrated + IoT/Cloud as stretch reading | Final NIGHTCRAWLER | APT kill chain / MITRE ATT&CK Navigator talk |

**Digital Forensics workshop placement (Friday Phase B/C):**
- Week 2 Friday — Disk forensics: what artifacts does SQLi leave on disk?
- Week 3 Friday — Log forensics: what does IDS evasion look like in logs?
- Week 4 Friday — Memory forensics: what does a WPA handshake capture leave in memory?

---

## Solo Accountability Mechanisms

### 1. Git Commit Audit
Review commit timestamps every Monday before The Brief. Back-loaded commits are raised directly: "Walk me through what you were doing Tuesday afternoon." Frame this as professional practice — real operators write logs contemporaneously.

### 2. The Rotation Principle
In every Debrief, probe one element the student chose *not* to highlight in their Incident Report. Read the report before the session. The thing they wrote in one sentence is usually the most important thing that happened.

### 3. Asymmetric Reading Challenge
One resource per week deliberately beyond CEH scope — original papers, primary sources. The student does not know which week it will be probed in The Brief.

| Week | Assigned Source |
|---|---|
| 2 | Jeff Forristal's original SQL injection paper (not a summary — the original) |
| 3 | Martin Roesch's Snort whitepaper |
| 4 | NIST SP 800-52 Rev 2 (TLS guidelines) |
| 5 | MITRE ATT&CK design philosophy paper — what does it *not* model and why? |

---

## Escalation Protocol

The student's daily Field Notes **blocker flag** must categorize the block:

| Type | Description | Response | Wait? |
|---|---|---|---|
| **1 — Environmental** | VM broken, tool error unrelated to approach | Fast fix (< 2 hrs). No pedagogy. | No |
| **2 — Conceptual** | "It worked but I don't know why" | Socratic: 1-3 questions that resolve the block. No direct answer. | No |
| **3 — Tactical** | Understands the concept, can't figure out next step | 2-hour wait rule, then 3 breadcrumbs max, no solution | Yes — 2 hrs |
| **Repeated Type 3** | Two hints given, still stuck | Live "operational consult" (30 min): instructor troubleshoots out loud | Schedule it |

**80/20 Hint Rule:** Give enough to get 80% of the way. The student finds the last 20% — the specific command, the exact payload.

**Post-block entry:** After any Type 2 or 3 block is resolved, the student must write a Field Notes entry: what did they understand now that they didn't, why were they stuck, what would have found it faster. Absence of this entry is a flag.

---

## Week-by-Week Instructor Notes

| Week | Meta-Priority |
|---|---|
| 1 | **Calibrate** — learn the student. Week 1 Brief: student presents their background and what they think a pen test actually involves. Debrief probes nmap output interpretation, not correctness. |
| 2 | **Push the abstraction jump** — web app logic is harder to reason about than port scans. Probe: "What does an attacker *do next* with this XSS?" |
| 3 | **Acknowledge the stakes** — Brief this week is a real self-assessment: "What do you know well enough to be trusted with? What don't you?" |
| 4 | **Inject energy** — wardriving breaks screen-stare. Lean into the Istanbul narrative for Lab 12 to make the abstract concrete. |
| 5 | **Role reversal** — Monday Brief: student explains NIGHTCRAWLER to the instructor *as if briefing a new junior analyst*. Teaching is the highest-order test of understanding. |

---

## Quick Reference Card

```
DAILY STRUCTURE
  Phase A (60 min) — CEH read → unanswerable question → answer it
  Phase B (75 min) — Assigned tool/CVE/DEFCON task → specific deliverable
  Phase C (45 min) — Pre-position for oral or lab work

ORAL FORMATS
  THE BRIEF    Monday 30 min   — verbal, no notes, student-led, cross-examine one claim
  THE DEBRIEF  Thursday 45-60  — Incident Report pre-submitted, rotation principle,
                                 always ends with Blue Team Flip

ACCOUNTABILITY
  Git timestamps   — when did the work actually happen?
  Rotation         — Debrief always probes what the student hid
  Asymmetric read  — one above-level primary source per week, probed randomly

ESCALATION
  Type 1 (env)     — fast fix
  Type 2 (concept) — Socratic questions
  Type 3 (tactical) — 2-hr wait → 3 breadcrumbs
  Repeated         — live operational consult (scarce, high-value)
```
