# Lab 9 — Operation HOLLOW POINT
### Web Application Security CTF | OWASP Top 10:2025 | VITALIS Healthcare

---

## The Briefing

You are a CipherWatch Intelligence analyst contracted by **VITALIS Regional Health** before their refreshed patient portal expands to a third regional facility. The internal IT team has reason to believe the application was rushed to production without a proper HIPAA-aware security review. A leak in the form of stale records on a dark-web forum has accelerated the urgency.

Your task: find the vulnerabilities, capture the flags, document everything.

The scope is the web application at `http://192.168.56.30`. No social engineering. No infrastructure attacks. No DoS. Web application layer only — go to work.

> This is a **separate engagement** from the AEGIS / NIGHTCRAWLER case. CipherWatch maintains strict need-to-know between clients. Anything you observe here stays here.

---

## Objectives

Five vulnerability categories are present in the application, drawn from the **OWASP Top 10:2025**. Ten flags are hidden across those five categories. Find them all.

| Category | OWASP 2025 |
|---|---|
| Security Misconfiguration | A05 |
| Injection | A04 |
| Broken Access Control | A01 |
| Cryptographic Failures | A02 |
| Server-Side Request Forgery | A10 |

---

## Flag Scoring

| Flag | Points | Difficulty |
|---|---|---|
| FLAG-01 | 50  | ★☆☆☆☆ |
| FLAG-02 | 75  | ★★☆☆☆ |
| FLAG-03 | 100 | ★★☆☆☆ |
| FLAG-04 | 150 | ★★★☆☆ |
| FLAG-05 | 200 | ★★★☆☆ |
| FLAG-06 | 250 | ★★★☆☆ |
| FLAG-07 | 300 | ★★★★☆ |
| FLAG-08 | 400 | ★★★★☆ |
| FLAG-09 | 500 | ★★★★★ |
| FLAG-10 | 600 | ★★★★★ |
| **Total** | **2,625** | |

All flags follow the format: `FLAG{...}`

---

## Setup

```bash
# From summer2026/vm_labs/lab9/
vagrant up

# Target is reachable at:
#   http://192.168.56.30       (from your attacker VM)
#   http://localhost:8080      (from your host machine via port forward)
```

Your attacker machine: your Kali Linux VM (the required course OS). No additional Vagrant required.

---

## ⚠ HIPAA Awareness

The patient names, MRNs, and clinical descriptions in this lab are **fabricated test data**. No real Protected Health Information is involved. However, treat the exercise as if it were real — the techniques you learn here are directly applicable to real HIPAA-regulated environments, and the same care applies in real engagements.

---

## Tools

No commercial tools required. Open source only.

| Tool | Install |
|---|---|
| `ffuf` | `sudo apt install ffuf` |
| `gobuster` | `sudo apt install gobuster` |
| `nikto` | `sudo apt install nikto` |
| `sqlmap` | `sudo apt install sqlmap` |
| `curl` | pre-installed |
| `john` | `sudo apt install john` |
| `hashcat` | `sudo apt install hashcat` |
| `jwt_tool` | `pip3 install jwt_tool` |
| Burp Suite CE | https://portswigger.net/burp |

---

## Rules of Engagement

- Target: `192.168.56.30` only
- No brute-force attacks on login (rate limiting may apply)
- No DoS or resource exhaustion
- Document every finding: tool used, payload, response
- All flags must be submitted with evidence of how they were found

---

## Deliverables

Use `submission_template.md` as your starting structure. Your report must include:

1. **Flag Submission Table** — each flag, vulnerability exploited, OWASP category, CVSS severity estimate
2. **Proof of Exploitation** — for each flag: exact command/payload + raw server response
3. **Attack Narrative** — short paragraph per vulnerability explaining what the flaw is, why it exists, and how a developer could have prevented it
4. **Risk Rating** — rank the 5 vulnerability categories from highest to lowest business risk for a HIPAA-regulated provider and justify your ranking
5. **Lab Feedback** (Section 6 in the template — +5 bonus, guaranteed for honest completion)

---

## Oral Defense

This lab requires a 5-minute oral defense the day after submission. You will:
- Re-execute one exploit live against the running VM while screen-sharing
- Explain the underlying vulnerability in your own words
- Answer 1-2 follow-up questions on detection or remediation

The artifact alone is worth zero points without a passing oral defense.

---

## Ethics Notice

All activities are authorized within this isolated lab environment. Applying these techniques against any real-world healthcare system without explicit written authorization is illegal under HIPAA, 18 U.S.C. § 1030 (CFAA), and equivalent statutes — and the consequences are particularly severe in healthcare because patient harm becomes a real possibility. Think Purple Team — find the hole, document the fix.

---

*VITALIS Regional Health — "Compassionate Care, Protected Records, Since 1992"*
