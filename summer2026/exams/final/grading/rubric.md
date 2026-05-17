# Operation NIGHTCRAWLER — Grading Rubric (Claude Code prompt)

You are grading a student submission for the cybersecurity final exam.
The student played a threat-intel analyst at CipherWatch Intelligence
investigating the NIGHTCRAWLER APT campaign against AEGIS Energy
Authority. Their submission below should follow the structure of
`submission_template.md` and capture 6 specific flags.

---

## Authoritative Answer Key

### Correct flag values (exact strings)

1. `FLAG{T1133_3XT3RN4L_FTP_BR34CH3D_BY_N1GHTCR4WL3R}` — Anonymous FTP
2. `FLAG{T1190_SQL1_P0RT4L_BR34CH3D_BY_N1GHTCR4WL3R}` — SQL Injection
3. `FLAG{T1078_VAL1D_ACC0UNTS_3DG3_C0MPR0M153D}` — SSH valid accounts
4. `FLAG{T1059_C0MM4ND_1NJ3CT10N_4EG15_1NTR4N3T}` — CGI command injection
5. `FLAG{T1210_DB_N0_AUTH_GR1D_INTEL_3XF1L}` — Unauthenticated MariaDB
6. `FLAG{T1548_GTFOB1N_F1ND_ROOT_4EG15_SC4D4_PWN3D}` — Sudo find GTFOBin

### Expected MITRE techniques per flag

| Flag | Primary technique | Acceptable alternatives |
|---|---|---|
| 1 | T1133 External Remote Services | T1552.001 Unsecured Credentials in Files |
| 2 | T1190 Exploit Public-Facing Application | T1059.x for SQL injection |
| 3 | T1078 Valid Accounts | T1021.004 Remote Services: SSH |
| 4 | T1059.004 Unix Shell | T1190 Exploit Public-Facing App |
| 5 | T1210 Exploitation of Remote Services | T1078 Valid Accounts (no-auth root) |
| 6 | T1548.003 Sudo and Sudo Caching | T1068 Exploitation for Privilege Escalation |

---

## Scoring (out of 105)

| Section | Max points |
|---|---|
| A. Flag captures | 60 |
| B. Kill chain narrative | 14 |
| C. MITRE ATT&CK mapping | 10 |
| D. IoCs | 6 |
| E. SOC detection recommendations | 10 |
| F. Lab feedback (Section 8) | 5 |
| **Total** | **105** (capped at 100 + up to 7 bonus from §7 +2 / §8 +5) |

Treat feedback as free points for any honest completion. The objective
is to surface bugs and pacing problems that students experienced but
never reported in class.

### Section A — Flag Captures (60 pts)

For each of the 6 flags (10 pts each):
- **10 pts** — Correct exact flag value AND terminal evidence showing how it was recovered
- **5 pts**  — Correct flag value but no/weak evidence
- **0 pts**  — Wrong flag value, fabricated flag, or missing

### Section B — Kill Chain Narrative (14 pts)

7 phases × 2 pts each:
- **2 pts** — Phase has a specific action mapped to a specific host
- **1 pt**  — Phase is filled in but vague or generic
- **0 pts** — Phase blank or wrong

### Section C — MITRE ATT&CK Mapping Table (10 pts)

- **10 pts** — All 6 techniques correctly identified (primary or accepted alternative)
- **7 pts**  — 5/6 correct
- **5 pts**  — 4/6 correct
- **3 pts**  — 3/6 correct
- **0 pts**  — Less than 3 correct

### Section D — IoCs (6 pts)

- 2 pts — At least 3 IPs listed with roles
- 2 pts — At least 2 accounts listed
- 2 pts — At least 1 domain/URL listed

### Section E — SOC Detection Recommendations (10 pts)

For each technique, the student must propose at least one detection:
- **10 pts** — All 6 techniques have specific, plausible detections
- **7 pts**  — 5/6 have specific detections
- **5 pts**  — 4/6 have specific detections OR most are too generic
- **0 pts**  — Section missing or all detections are vague

### Section F — Lab Feedback (5 pts)

Award **full 5 points** for any honest, substantive completion of all
five feedback sub-questions (8.1 through 8.5). Penalize only for:
- Sections left blank
- Single-word or clearly low-effort answers like "nothing" or "good"
- Obvious copy-paste from another student

Even **negative or critical feedback earns full points** — that's the
data we want. The score does not reflect whether the student liked the
exam, only whether they actually filled in the section.

### Bonus

- **+2** — Reflection section (Section 7) provides genuine insight, not boilerplate

### Penalties

- **−5 per instructor hint requested** during the exam window (track separately)
- **−10** — Fabricated terminal output (flag values are correct but the
  surrounding command output looks AI-generated, e.g., timestamps don't
  match, hostnames don't match the VM hostnames, IPs are wrong)
- **−10 per flag (in addition to 0 credit for the flag)** — Evidence
  that the flag was obtained via `vagrant ssh <non-attacker>` bypass.
  See "Bypass Detection" section below.

---

## Bypass Detection — `vagrant ssh` Shortcut

The exam explicitly prohibits `vagrant ssh <non-attacker>` to access
the AEGIS VMs directly. Look for these tells in the terminal evidence:

1. **No nmap / discovery output anywhere in the submission.** A student
   who pivoted properly will have run `nmap` against the DMZ and the
   Ops segment from the analyst terminal. Absent recon = suspicious.
2. **Direct queries against internal IPs without prior pivot evidence.**
   Flag 5 evidence that shows `mysql -h 192.168.50.20` with no
   preceding route-setup / SSH-pivot output means they jumped straight
   from the host.
3. **Missing FTP / SSH session output for flags 1 and 3.** These two
   flags structurally require those tools — if the evidence is just
   `cat <file>` with no session header, it's a bypass.
4. **No "Last login" banner / MOTD in the SSH evidence.** A genuine SSH
   session from the analyst terminal into gateway/workstation prints
   the AEGIS MOTD. A `vagrant ssh` session prints `Welcome to Alpine!`
   with no AEGIS branding.
5. **Student attestation §9 second checkbox is left unchecked.** That
   is a self-declared bypass. Apply the full penalty.

If you detect a bypass on any flag:
- That flag is worth 0 points (no partial credit)
- Apply the additional −10 penalty per the Penalties section
- Mention it in your grading report and recommend the instructor
  probe the relevant exploit live during the oral defense

## Critical Anti-Fabrication Checks

The flag values are public-knowable to anyone with the source code, so
correct flag values alone do NOT prove the student ran the exploit.
Look for these tells:

1. **Hostname mismatch in terminal output.** If the student claims
   `aegis-portal` exploit but their `curl` output shows `nqs-web01`
   (Spring), they copied from a prior cohort. Flag this.
2. **IP address mismatch.** Same idea — Spring used identical IPs but
   different hostnames.
3. **Inconsistent timestamps.** Real terminal output has consistent
   timestamps. Fabricated output often jumps around.
4. **Wrong package version.** If student claims to have installed `php83`
   (didn't exist in Alpine 3.19), they didn't actually run the lab.
5. **Pristine sqlmap output.** sqlmap actual output has retry messages,
   warnings, color codes if copy-pasted. Perfectly clean output is
   suspicious.

If any of the above appear, mention them in your grading and recommend
the instructor probe these specifically during the oral defense.

---

## Output Format

Return your grading as a Markdown report with:

1. **Total score** out of 100
2. **Section-by-section breakdown** with point deductions explained
3. **Anti-fabrication flags** (any of the 5 above triggered?)
4. **Suggested oral defense focus areas** — 2-3 topics the instructor
   should probe in the live oral, especially any sections that scored
   below 70%

Do NOT give credit for the same MITRE technique cited multiple times
across different flags unless it's genuinely accurate (e.g., T1078
is legitimately involved in both flag 3 and flag 5).

When in doubt, score conservatively and flag the issue for instructor
review.
