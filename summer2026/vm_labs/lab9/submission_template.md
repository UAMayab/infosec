# Operation HOLLOW POINT — Penetration Test Report
## VITALIS Regional Health — Patient Portal Security Assessment

| Field | Value |
|---|---|
| **Analyst(s)** | [Full Name(s) — Student ID(s)] |
| **Date** | [Submission date] |
| **Course** | Cybersecurity — Summer 2026 |
| **Engagement** | VITALIS Patient Portal v3.4.1 |

---

## 1. Executive Summary

[2–3 paragraphs: scope, methodology, total flags captured, overall security posture, key recommendation for VITALIS. Treat this as the section a CISO actually reads.]

---

## 2. Flag Submission Table

| # | Flag value | OWASP | CVSS (est.) | Time to capture |
|---|---|---|---|---|
| 1 | `FLAG{...}` | A05 | | |
| 2 | `FLAG{...}` | A05 | | |
| 3 | `FLAG{...}` | A04 | | |
| 4 | `FLAG{...}` | A04 | | |
| 5 | `FLAG{...}` | A01 | | |
| 6 | `FLAG{...}` | A01 | | |
| 7 | `FLAG{...}` | A02 | | |
| 8 | `FLAG{...}` | A02 | | |
| 9 | `FLAG{...}` | A10 | | |
| 10 | `FLAG{...}` | A10 | | |

**Total points captured:** ___ / 2,625

---

## 3. Proof of Exploitation

### FLAG 1 — Security Misconfiguration (.env exposure)

**Vulnerability:** [one sentence]

**Exploitation command:**
```bash
[paste exact command]
```

**Server response:**
```
[paste raw response with flag value visible]
```

**Why this works:** [1–2 sentences]

**Remediation:** [1 sentence]

---

### FLAG 2 — Default Admin Credentials

**Vulnerability:**

**Exploitation:**
```bash
[command]
```

**Response:**
```
[response]
```

**Why / Remediation:**

---

### FLAG 3 — SQL Injection (Login Bypass)

**Vulnerability:**

**Exploitation payload:**
```
[payload]
```

**Full exploitation command:**
```bash
[command]
```

**Response:**
```
[response]
```

**Why / Remediation:**

---

### FLAG 4 — UNION-Based SQL Injection

**Vulnerability:**

**Column-count discovery:** [explain how you determined the number of columns]

**Final payload:**
```
[payload]
```

**Exploitation command:**
```bash
[command]
```

**Response:**
```
[response]
```

**Why / Remediation:**

---

### FLAG 5 — IDOR (Cross-record visit history)

**Vulnerability:**

**Exploitation:**
```bash
[command]
```

**Response (flag in `notes` field):**
```
[response]
```

**Why / Remediation:**

---

### FLAG 6 — Forced Browsing to Internal Document

**Vulnerability:**

**Enumeration tool output:**
```
[ffuf or gobuster output]
```

**Final URL:**
```
[URL]
```

**Why / Remediation:**

---

### FLAG 7 — MD5 Crack → CMO Login

**Vulnerability:**

**Hash extracted:**
```
[hash:user]
```

**Cracking command:**
```bash
[john or hashcat command]
```

**Cracked password:** `[password]`

**Login + dashboard access proof:**
```
[paste login response token + screenshot description of dashboard banner showing flag]
```

**Why / Remediation:**

---

### FLAG 8 — JWT Algorithm Confusion / Forgery

**Vulnerability:**

**Attack path used:** [`alg:none` OR known-secret HS256 forgery]

**Original token (decoded):**
```json
[paste decoded header + payload]
```

**Forged token:**
```
[paste the forged JWT]
```

**Exploitation command:**
```bash
[curl with forged Bearer token]
```

**Response (`system_flag` field):**
```
[response]
```

**Why / Remediation:**

---

### FLAG 9 — SSRF to Internal Service

**Vulnerability:**

**Discovery:** [how did you identify the SSRF sink?]

**Exploitation command:**
```bash
[curl POST to /api/appointment/notify with callback_url=http://localhost:8888/internal/config]
```

**Response (internal config JSON with flag):**
```
[response]
```

**Why / Remediation:**

---

### FLAG 10 — SSRF + file:// Protocol

**Vulnerability:**

**Exploitation command:**
```bash
[curl POST with callback_url=file:///var/www/app/secret/phi_master_key.txt]
```

**Response (file contents):**
```
[response]
```

**Why / Remediation:**

---

## 4. Attack Narrative — Vulnerability Categories

For each of the 5 OWASP categories present, write one paragraph: what the flaw is, why it exists in this application, the realistic impact in a HIPAA-regulated environment, and how a developer would prevent it.

### A05 — Security Misconfiguration
[paragraph]

### A04 — Injection
[paragraph]

### A01 — Broken Access Control
[paragraph]

### A02 — Cryptographic Failures
[paragraph]

### A10 — Server-Side Request Forgery
[paragraph]

---

## 5. Risk Ranking — Highest to Lowest Business Risk

Order the 5 vulnerability categories from highest to lowest business risk for VITALIS Regional Health (a HIPAA-regulated provider). Justify each ranking with 1-2 sentences.

| Rank | Category | Justification |
|---|---|---|
| 1 | | |
| 2 | | |
| 3 | | |
| 4 | | |
| 5 | | |

---

## 6. Lab Feedback (+5 bonus pts — guaranteed for honest completion)

Negative or critical feedback still earns full points. Be direct.

### 6.1 Did anything in the lab not work as expected?
*(Bugs, broken commands, packages that wouldn't install, the VM that wouldn't provision, instructions that were unclear. Be specific — paste the error you saw.)*

### 6.2 What was the hardest part — and was it the *intended* difficulty?

### 6.3 What was the most useful tool or concept you learned?

### 6.4 If you could change ONE thing about this lab, what would it be?

### 6.5 How many hours did you actually spend on this lab?

---

## 7. Attestation

- [ ] All flag values above were obtained by me/us, not from other students, AI tools, or prior cohorts' walkthroughs.
- [ ] I/we can demonstrate any exploit live during the oral defense.
- [ ] I/we acknowledge that failing the oral defense results in a 0 on this lab regardless of this submission.

**Signature:** [Type your name(s)]
**Date:** [YYYY-MM-DD]
