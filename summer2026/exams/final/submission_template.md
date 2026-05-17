# Operation NIGHTCRAWLER — Threat Intel Report

| Field | Value |
|---|---|
| **Analyst** | [Full Name(s) — Student ID(s)] |
| **Team** | Solo / Pair |
| **Date** | [Submission date] |
| **Engagement** | AEGIS Energy Authority — NIGHTCRAWLER attribution |

---

## 1. Executive Summary

[One paragraph: who is NIGHTCRAWLER, what did they do, what's the
worst-case scenario if AEGIS had not engaged CipherWatch.]

---

## 2. Flag Captures

### FLAG 1 — Initial Access

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:** [1–2 sentences]

**Terminal evidence:**
```
[paste your actual terminal output showing the discovery — ftp session, commands, output]
```

**MITRE ATT&CK technique:** Txxxx — [name]

---

### FLAG 2 — Customer Portal

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:**

**Terminal evidence:**
```
[paste curl / sqlmap output showing the exploit]
```

**MITRE ATT&CK technique:**

---

### FLAG 3 — Edge Gateway Pivot

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:**

**Terminal evidence:**
```
[paste SSH session + cat command output]
```

**MITRE ATT&CK technique:**

---

### FLAG 4 — Internal Tools Command Injection

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:**

**Exploitation URL:**
```
[paste the crafted URL]
```

**Terminal evidence:**
```
[paste curl output showing the flag content]
```

**MITRE ATT&CK technique:**

---

### FLAG 5 — Grid Database Unauthenticated Access

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:**

**Terminal evidence:**
```
[paste mysql session output]
```

**MITRE ATT&CK technique:**

---

### FLAG 6 — SCADA Workstation Privilege Escalation

**Captured value:**
```
[paste FLAG{...} here]
```

**Path to recovery:**

**Terminal evidence:**
```
[paste SSH session + sudo command + cat /root/...]
```

**MITRE ATT&CK technique:**

---

## 3. Kill Chain Narrative

| Phase | Action You Took | Affected Host |
|---|---|---|
| Reconnaissance | | |
| Initial Access | | |
| Discovery | | |
| Lateral Movement | | |
| Privilege Escalation | | |
| Collection | | |
| Exfiltration (or staged) | | |

---

## 4. MITRE ATT&CK Technique Mapping

| Flag | Technique ID | Technique Name | Tactic |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| 3 | | | |
| 4 | | | |
| 5 | | | |
| 6 | | | |

---

## 5. Indicators of Compromise (IoCs)

### IP Addresses Observed

| IP | Role | Evidence |
|---|---|---|
| | | |
| | | |
| | | |

### Compromised Accounts

| Account | System | How discovered |
|---|---|---|
| | | |
| | | |

### Domains / URLs

| Domain or URL | Context |
|---|---|
| | |

### Files of Interest

| Path | Why it matters |
|---|---|
| | |
| | |

---

## 6. SOC Detection Recommendations

For each technique observed, recommend at least one concrete detection
the AEGIS SOC could deploy.

### T____ — [name]

**Detection idea:** [Sigma rule, snort rule, auditd config, query, etc.]

**Why it works:**

**False positive risk:**

---

### T____ — [name]

**Detection idea:**

**Why it works:**

**False positive risk:**

---

[Repeat for all 6 techniques]

---

## 7. Reflection (optional, +2 bonus)

What was the most surprising thing you learned? Where in NIGHTCRAWLER's
kill chain would you focus AEGIS's limited blue-team budget if you
could only fix one thing?

---

## 8. Lab Feedback (5 points — guaranteed if completed honestly)

Your candid feedback is critical to making this course better. These
points are awarded for completing the section, not for what you say —
so be honest. Negative feedback is welcomed.

### 8.1 Did anything in the lab not work as expected?

[Bugs, broken commands, packages that wouldn't install, VMs that
wouldn't provision, instructions that were unclear, network behavior
that was confusing. Be specific — paste the error you saw.]

### 8.2 What was the hardest part — and was it the *intended* difficulty?

[Sometimes a flag is hard because the technique is hard. Sometimes a
flag is hard because the instructions or the VM are buggy. Help me
tell the difference.]

### 8.3 What was the most useful tool or concept you learned?

[One sentence is fine.]

### 8.4 If you could change ONE thing about this exam, what would it be?

[Difficulty? Time window? Scope? Specific flag mechanics? Be direct.]

### 8.5 How many hours did you actually spend on this exam?

[Including reading, setup, attacks, writing the report. Rough estimate is fine.]

---

## 9. Attestation

- [ ] All flag values above were obtained by me/us, not from other
      students or AI tools generating fake outputs.
- [ ] **I did NOT use `vagrant ssh <node>` to access any VM other than
      `attacker`. All flags were captured by traversing the network
      from the analyst terminal.**
- [ ] I/we can demonstrate any of the above exploits live during the
      oral defense.
- [ ] I/we acknowledge that failing the oral defense results in a 0
      on this exam regardless of this submission.

**Signature:** [Type your name(s)]

**Date:** [YYYY-MM-DD]
