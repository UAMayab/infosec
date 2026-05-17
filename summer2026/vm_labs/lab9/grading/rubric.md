# Lab 9 — Operation HOLLOW POINT — Grading Rubric (Claude Code prompt)

You are grading a student submission for the Summer 2026 web exploitation lab. The students played CipherWatch SOC analysts pen-testing the VITALIS Regional Health patient portal. The expected submission follows `submission_template.md` and captures 10 specific flags.

Grade out of 105 (100 base + 5 feedback bonus).

---

## Authoritative Flag Values (exact strings)

| # | Flag value | OWASP | Pts |
|---|---|---|---|
| 1 | `FLAG{c0nf1g_l34k5_b4r3_yr_phi}` | A05 | 50 |
| 2 | `FLAG{d3f4ult_cr3d5_vs_h1pa4_d011ar5}` | A05 | 75 |
| 3 | `FLAG{sql1_3xp0s3s_ph1_d4t4_v1t4l15}` | A04 | 100 |
| 4 | `FLAG{un10n_3xtr4cts_ph1_4rch1v3}` | A04 | 150 |
| 5 | `FLAG{1d0r_vs_cm0_p4t13nt_r3c0rd}` | A01 | 200 |
| 6 | `FLAG{f0rc3d_br0w53_h1pa4_l34k}` | A01 | 250 |
| 7 | `FLAG{r0cky0u_cr4ck3d_cm0_p4ssw0rd}` | A02 | 300 |
| 8 | `FLAG{jwt_4lg0n0n3_v1t4l15_4dm1n_3sc}` | A02 | 400 |
| 9 | `FLAG{ssrf_t4pp3d_ehr_1nt3rn4l5}` | A10 | 500 |
| 10| `FLAG{ssrf_f1l3_p4y3s_ph1_m4st3rk3y}` | A10 | 600 |

**Total possible flag points:** 2,625

---

## Scoring Buckets (out of 105)

| Section | Max | Notes |
|---|---|---|
| A. Flag captures (correct value + evidence) | 50 | scaled by flag points captured / 2625 × 50 |
| B. Proof of exploitation quality | 20 | actual commands + raw responses, not paraphrased |
| C. Attack narrative (5 OWASP paragraphs) | 20 | depth, accuracy, remediation cited |
| D. Risk ranking justification | 10 | meaningful HIPAA-aware reasoning, not generic |
| E. Lab Feedback (Section 6) | +5 | honest completion of all 5 sub-questions |
| **Total** | **105** | |

---

## Section A — Flag Captures (50 pts max)

Compute: `(sum of points for correct flags) / 2625 × 50`

Award full per-flag points only when the flag string is exact AND the submission shows actual exploitation evidence (command + response).

**Half credit** when the flag string is correct but evidence is missing/weak.

**Zero credit** for:
- Wrong flag value
- Flag pulled from another student's submission (academic integrity)
- Hostnames from Spring's NorthStar lab appearing in evidence (`northstar`, `cfo.harris`, etc.) — see Fabrication Detection below

---

## Section B — Proof of Exploitation (20 pts)

For each flag with evidence:
- Real terminal output with timestamps and correct hostnames
- Exact exploitation command shown (not "I used sqlmap")
- Raw server response (JSON / HTML excerpts)

Deduct 2 pts per flag where evidence is just "I got it" with no command/response.

---

## Section C — Attack Narrative (20 pts, 4 pts per category)

For each OWASP category (A01, A02, A04, A05, A10), the student should write a paragraph covering:
- What the flaw is in this application specifically
- Why it exists (root cause, not symptom)
- Realistic HIPAA-regulated impact (not generic "data could be stolen")
- Concrete remediation (specific code change, not "use defense in depth")

**Full 4 pts** for a paragraph that hits all four.
**2 pts** for vague or boilerplate.
**0 pts** for missing.

---

## Section D — Risk Ranking (10 pts)

Order the 5 OWASP categories from highest to lowest business risk for a HIPAA-regulated provider. Look for:
- Justification cites HIPAA / PHI specifically (not generic risk language)
- Reasonable ordering (SSRF + Injection + Cryptographic Failures at top is defensible; ordering Auth/Access Control at top is also defensible — both can earn full credit if justified)

**10 pts:** Clear ordering with HIPAA-specific reasoning per item.
**6 pts:** Ordering present but generic risk language.
**0 pts:** Section missing.

---

## Section E — Lab Feedback (+5 bonus pts)

Award **full 5 points** for honest, substantive completion of all 5 sub-questions (6.1 – 6.5).

**Negative or critical feedback earns full credit.** The goal is data, not flattery.

Penalize only:
- Blank sections
- Single-word answers like "nothing" or "fine"
- Obvious copy-paste from another student

---

## Penalties

- **−5 per instructor hint requested** (instructor tracks separately)
- **−10 for fabricated terminal output** (see Fabrication Detection)
- **0 for entire exam** if alert logs contain hostnames or IPs from Spring's NorthStar lab (`northstar`, `cfo.harris`, `NS-100-XXX`, `secret123`)

---

## Fabrication Detection

This lab was rewritten from Spring's NorthStar Bank scenario. Anti-fabrication tells:

1. **Hostname tells:** The current lab is `vitalis-portal`. Output mentioning `northstar`, `northstar-bank`, or `corpintranet` is from a prior cohort or an AI hallucination.
2. **Username tells:** Current users are `m.lopez`, `r.kim`, `dr.vance`, `admin`. Output mentioning `john.doe`, `jane.smith`, or `cfo.harris` is fabricated.
3. **Account-number tells:** Current MRNs use `MRN-100-XXX-XXXX`. Output mentioning `NS-100-XXX-XXXX` is from Spring.
4. **JWT secret tells:** The current secret is `vitalis2026`. Output showing `secret123` (Spring's secret) means the student didn't actually read the .env file in this lab.
5. **Path tells:** Current SSRF target file is `/var/www/app/secret/phi_master_key.txt`. Output showing `master_key.txt` (no `phi_` prefix) is fabricated.
6. **Flag-name semantics:** Current flag values include `phi`, `hipaa`, `cmo`, `vitalis`, `ehr`. Flag values that say `northstar`, `bank`, `cfo`, `vault`, `financial` etc. are wrong by definition.

If any of the above appear, flag it in your grading and recommend the instructor probe that specific finding live during the oral defense.

---

## Output Format

Return your grading as a Markdown report with:

1. **Total score** out of 105 (and what the equivalent grade is out of 100 separately)
2. **Section-by-section breakdown** with point deductions explained
3. **Fabrication flags** (any of the 6 above triggered? cite the specific tell)
4. **Recommended oral defense focus** — 2–3 specific exploits the instructor should probe live during the oral

Score conservatively when in doubt. The oral defense is the final arbiter.
