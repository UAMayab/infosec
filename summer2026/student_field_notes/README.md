# Field Notes Log — CipherWatch Intelligence
## Junior Analyst Probationary Assessment — Summer 2026

This is your operational log. Every working day you fill in the file for that day and commit it before you close your laptop. No entry = no credit. Commit *while you work*, not all at once at the end of the day — your commit timestamps are reviewed every Monday before The Brief.

---

## Directory Structure

```
student_field_notes/
├── templates/
│   ├── daily_entry.md       ← reference copy of the daily format
│   └── incident_report.md   ← reference copy of the Incident Report format
├── week1_jun01-05/          ← pre-created daily files, fill them in
├── week2_jun08-12/
├── week3_jun15-19/
├── week4_jun22-26/
└── week5_jun29-jul03/
```

Each week folder contains 5 daily files (Mon–Fri) plus an Incident Report file for Thursday's Debrief.

---

## Daily Rhythm (3 hours)

| Phase | Time | What you produce |
|---|---|---|
| **A — Domain Read** | 60 min | One "explain it to a 10-year-old" paragraph + one question you cannot answer by re-reading the same chapter (and your answer, researched by EOD) |
| **B — Tool / CVE / DEFCON** | 75 min | Specific deliverable on the instructor-assigned task. DEFCON talks come with a written output — not optional. |
| **C — Pre-Position** | 45 min | Prep for the next oral. Before The Brief: verbal 3-bullet summary. Before The Debrief: Incident Report draft. Otherwise: lab work. |

---

## The Two Oral Interactions

### THE BRIEF — Every Monday, 30 min
You brief the instructor as if reporting to an operational commander. **No slides. No notes during delivery.** You own the first 15 minutes; the instructor cross-examines for the second 15.

Your 3-5 minute verbal summary must cover:
1. What you learned last week (3 bullets max)
2. What you expect this week's lab to technically require
3. One open intelligence question you are bringing into the week

If you cannot answer a cross-examination question mechanistically, you earn a **"verify by Wednesday"** task — a specific write-up due before the Debrief.

### THE DEBRIEF — Every Thursday, 45–60 min
Submit your Incident Report at least **2 hours before** the session. You walk the report verbally for the first 10 minutes; the instructor cross-examines for the next 25. The session always ends with a **Blue Team Flip** — you defend the target you just attacked.

---

## Blocker Flag Taxonomy

When you are stuck, flag it in your daily entry with the correct type:

| Type | What it is | What happens |
|---|---|---|
| **1 — Environmental** | VM broken, tool error unrelated to your approach | Instructor responds within 2 hours. Fast fix. |
| **2 — Conceptual** | You ran a command and it worked but you do not know why | Instructor responds with 1-3 questions. No direct answers. You research. |
| **3 — Tactical** | You understand the concept but cannot figure out next steps | Wait 2 hours first. Then flag it. Instructor gives 3 breadcrumbs, no solution. |
| **Repeated Type 3** | Two hints given, still stuck | Instructor schedules a live "operational consult" |

After any Type 2 or Type 3 block is resolved, your next daily entry must include a post-block section: what you now understand, why you were stuck, what would have found it faster.

---

## Commit Discipline

- Commit after Phase A, after Phase B, and at end of day minimum
- Commit messages should be specific: `week2/wed_jun10: Phase B - CVE-2023-44487 OSI analysis`
- A single commit at 11pm covering an entire day is evidence of post-hoc reconstruction
