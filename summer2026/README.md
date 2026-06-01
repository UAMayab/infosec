# Anahuac Mayab University
## Information Technology and Digital Business Engineering
## Cybersecurity — Summer 2026 (Intensive)

### Book: Maurushat, Alana. _Ethical Hacking_. Ottawa, Ontario: University of Ottawa Press, 2019. Web.
### Professor Miguel A. Guirao Aguilera. MGTI, GCIH, CC, GitHub Fundamentals.
### e-mail: miguel.guirao@anahuac.mx

#### Office Hours: Zoom, daily, 30 min after class.

---

## TERM OVERVIEW

| Field | Value |
|---|---|
| **Term** | Summer 2026 (Compressed / Intensive) |
| **Dates** | June 1 — July 3, 2026 |
| **Format** | Online (Zoom + Microsoft Teams screen share) |
| **Cadence** | Daily, Monday–Friday |
| **Total Sessions** | 25 |
| **Expected Cohort** | ~8 students |

This is an **intensive compressed version** of the Spring 2026 cybersecurity course. Same hands-on philosophy, accelerated pace, and tightened assessment to defeat AI-assisted shortcuts.

---

## INTRODUCTION

Welcome to a five-week deep dive into ethical hacking. Online classes face a real problem: AI tools make it trivial to fake competence on written assignments. This summer, every lab you submit is paired with a short **oral defense** — you will walk me through your work live, demonstrate your exploits on the actual infrastructure, and answer follow-up questions. There is no faking a captured flag from a real exploit chain.

If you can do the labs, you will pass. If you used AI to do the labs without understanding the underlying techniques, the oral defense will reveal that. Choose accordingly.

---

## REQUIRED STUDENT SETUP — Do This Before Day 1

Spring 2026 allowed Kali Linux or ParrotOS interchangeably. That created friction — some tools were not on both, and "package not found" wasted hours of lab time. **For Summer 2026, the required student OS is Kali Linux.** No exceptions, no substitutions.

### Attacker / student platform

| Requirement | Value |
|---|---|
| **OS** | **Kali Linux 2025.x** (current rolling release at term start) |
| **Install format** | Official Kali VirtualBox OVA (recommended) — `kali-linux-2025.x-virtualbox-amd64.ova` |
| **Download** | <https://www.kali.org/get-kali/#kali-virtual-machines> |
| **RAM allocated to VM** | 4 GB minimum (6 GB recommended) |
| **Disk for VM** | 25 GB free |
| **CPU cores** | 2 |
| **Host RAM total** | 8 GB minimum, 16 GB recommended |

### Why Kali specifically

1. **Tool coverage.** Kali ships every tool you need across all 6 labs out of the box — aircrack-ng suite, sqlmap, nikto, hydra, john, hashcat, jwt_tool, ffuf, gobuster, metasploit, burp, wireshark, gpsd. ParrotOS is missing or has older versions of several of these.
2. **Documentation density.** When you hit a problem at 11 PM the night before a submission, Kali has 10× more useful hits on Google than the same query for Parrot. Stack Overflow, Reddit, and the official Kali forum are all active.
3. **Industry alignment.** Kali is the de facto standard for offensive security work and the OSCP exam. If you continue in this field, this is what you will use. Start now.

### Lab target VMs

The lab and exam VMs (Alpine 3.19, Ubuntu 22.04) are spun up via Vagrant + VirtualBox on your **host machine**, not inside Kali. Your Kali VM is your attacker terminal — the targets live in separate VirtualBox VMs that Vagrant manages.

Total VirtualBox footprint at peak (mid-Week 5, NIGHTCRAWLER running): ~2.5 GB across 7 lab VMs + 6 GB for your Kali VM = **8.5 GB combined**. Plan accordingly.

---

## ANTI-CHEATING POLICY — ORAL DEFENSES

Every lab in this course requires:
1. **Written submission** in Markdown (terminal output, screenshots, explanations)
2. **Live oral defense** — 5 minutes per student, scheduled the day after the lab is due

During the oral defense, you will:
- Re-execute one exploit from your lab on the live VM while screen-sharing
- Explain the underlying vulnerability in your own words
- Answer 2–3 follow-up questions about variations or detection

**Both components must pass.** A lab artifact alone is worth zero points without a successful oral defense.

You may use any AI tool you like to **learn** the material. You may not use AI to **fake competence** during oral defense.

---

## FIVE-WEEK CALENDAR

### Week 1 — Reconnaissance Foundations (June 1–5)

| Day | Date | Topic | Lab / Assessment |
|---|---|---|---|
| Mon | Jun 1 | Course intro · Oral defense rules · Nmap demo | **Lab 0 launch** |
| Tue | Jun 2 | Reconnaissance & OSINT · Metasploit intro | Lab 0 work |
| Wed | Jun 3 | Scanning & Enumeration · NSE deep dive | **Lab 0 due** |
| Thu | Jun 4 | **Lab 0 oral defenses** (5 min/student) | — |
| Fri | Jun 5 | Vulnerability analysis · CVE/CVSS | Workshop: Metasploit |

### Week 2 — System & Web Attacks (June 8–12)

| Day | Date | Topic | Lab / Assessment |
|---|---|---|---|
| Mon | Jun 8 | Password cracking theory · John, Hashcat | **Lab 7 launch** |
| Tue | Jun 9 | DVWA setup · OWASP Top 10:2025 overview | Lab 7 work |
| Wed | Jun 10 | Web exploitation: SQLi · XSS · CSRF | **Lab 7 due** · **Lab 10 launch** |
| Thu | Jun 11 | **Lab 7 oral defenses** | Lab 10 work |
| Fri | Jun 12 | File upload · Command injection | Workshop: tcpdump |

### Week 3 — Defense, IDS, Midterm (June 15–19)

| Day | Date | Topic | Lab / Assessment |
|---|---|---|---|
| Mon | Jun 15 | **Lab 10 due + oral defenses** | — |
| Tue | Jun 16 | Firewall theory · UFW · iptables | **Lab 8 launch** |
| Wed | Jun 17 | Snort IDS · Rule writing | Lab 8 work |
| Thu | Jun 18 | **Lab 8 due + oral defenses** | **Midterm launch** — Operation IRON CURTAIN |
| Fri | Jun 19 | Midterm work day · Office hours | — |

### Week 4 — Wireless, TLS, Crypto (June 22–26)

| Day | Date | Topic | Lab / Assessment |
|---|---|---|---|
| Mon | Jun 22 | Wireless security · aircrack-ng | **Lab 11 launch** · **Midterm due** |
| Tue | Jun 23 | Wardriving session · Midterm oral defenses | Lab 11 work |
| Wed | Jun 24 | Cryptography fundamentals · TLS handshake | **Lab 12 launch** |
| Thu | Jun 25 | **Lab 11 due + oral defenses** | Lab 12 work |
| Fri | Jun 26 | TLS hardening practice | Workshop: Rainbow tables |

### Week 5 — Final Exam (June 29 – July 3)

| Day | Date | Topic | Lab / Assessment |
|---|---|---|---|
| Mon | Jun 29 | **Lab 12 due + oral defenses** | **Final launch** — Operation NIGHTCRAWLER |
| Tue | Jun 30 | Final work day · Tool support | — |
| Wed | Jul 1 | Final mid-progress check-in | — |
| Thu | Jul 2 | **Final due** · Final oral defenses begin | — |
| Fri | Jul 3 | Final orals continued · Course wrap-up | — |

---

## GRADING

| Component | Weight |
|---|---|
| Lab artifacts (6 labs × ~3.3%) | 20% |
| Lab oral defenses (6 labs × ~3.3%) | 20% |
| Midterm — Operation IRON CURTAIN (Snort IDS) | 25% |
| Final — Operation NIGHTCRAWLER (APT CTF) | 35% |

**Pass requirement:** Each component (artifact + oral defense) must independently pass. AI use without understanding will be detected during oral defenses and result in a zero on that lab.

---

## LABS

| Lab | Title | Description | Status |
|---|---|---|---|
| [Lab 0](../vm_labs/lab0/README.md) | Nmap Workshop — Vulnerable VM | Network scanning and service enumeration fundamentals | ↗ reused from Spring |
| [Lab 7](../vm_labs/lab7/README.md) | Password Cracking | Extract Linux/Windows hashes via reverse shell, crack with John and hashcat | ↗ reused from Spring |
| [Lab 8](../vm_labs/lab8/README.md) | Firewall Hardening | UFW and iptables rules on a purpose-built VM | ↗ reused from Spring |
| [Lab 9 — **Operation HOLLOW POINT**](vm_labs/lab9/README.md) | Healthcare Data Breach Web CTF | VITALIS Regional Health patient portal pen-test. 10 OWASP Top 10:2025 flags across SQLi, IDOR, JWT forgery, SSRF, and more | ✅ summer rewrite |
| [Lab 10](../vm_labs/lab10/README.md) | Web App Security Field Guide | DVWA exploitation reference with Purple Team analysis | ↗ reused from Spring |
| [Lab 11 — **Operation OPEN AIR**](vm_labs/lab11/README.md) | Wardriving & WiFi Assessment | Solo passive wireless survey of your own neighborhood with aircrack-ng + gpsd. KML map + professional security assessment report | ✅ summer rewrite |
| [Lab 12 — **Operation LAST TRANSMISSION**](vm_labs/lab12/README.md) | TLS Hardening | Istanbul/BOSPHORUS Collective. Generate keys + certs, configure Apache HTTPS, force redirect + HSTS, harden ciphers, compare plaintext vs ciphertext on the wire | ✅ summer rewrite |

## EXAMS

| Exam | Title | Description | Status |
|---|---|---|---|
| [Midterm — **Operation IRON CURTAIN**](exams/midterm/README.md) | Snort IDS Detection | CipherWatch SOC pre-engagement on AEGIS Energy. Deploy a Snort 2.9 sensor, write 2 custom detection rules, replay NIGHTCRAWLER's recon TTPs and prove the sensor catches them. **Blue Team mirror of the Final.** | ✅ summer rewrite |
| [Final — **Operation NIGHTCRAWLER**](exams/final/README.md) | Modern APT CTF | CipherWatch analyst traces a nation-state APT through AEGIS Energy Authority's compromised infrastructure. 7 Alpine VMs, 6 MITRE-tagged flags, full kill-chain report + IoCs + SOC detection recommendations. | ✅ summer rewrite |

### Narrative arc — the CipherWatch journey

All four summer rewrites share a single fictional employer: **CipherWatch Intelligence**, a private threat-intel firm. The student progresses across the term from junior analyst to field-ready operator:

```
Week 2  HOLLOW POINT     ───▶  Red Team    (web exploitation, 10 OWASP flags)
Week 3  IRON CURTAIN     ───▶  Blue Team   (Snort detection, mirror of the Final)
Week 4  OPEN AIR         ───▶  Field disc. (wardriving, "GPS first, then capture")
Week 4  LAST TRANSMISSION ──▶  Blue Team   (TLS capstone, Istanbul farewell)
Week 5  NIGHTCRAWLER     ───▶  Red Team    (APT investigation, full kill chain)
```

The midterm and final cross-reference: the same TTPs (anonymous FTP, web SQLi, command injection) that students *defend against* in IRON CURTAIN are the techniques they *use offensively* in NIGHTCRAWLER. Catching your own rules fire in Week 3 and then exploiting the same hole in Week 5 is the closure moment the course is built around.

### Build status (as of 2026-05-16)

All summer rewrites are built and four of five validated end-to-end via `vagrant up`:
- ✅ HOLLOW POINT — all 10 flags reachable (3 silent Spring bugs fixed during validation)
- ✅ IRON CURTAIN — both custom rules fire on attack traffic (4 silent Spring bugs fixed)
- ✅ NIGHTCRAWLER — full attack chain works end-to-end (3 silent Spring bugs fixed)
- ✅ LAST TRANSMISSION — all 6 parts walk clean, zero bugs
- 🌍 OPEN AIR — field exercise on student's own laptop, no VM to validate

Every submission template includes a **5-point Lab Feedback section** (guaranteed bonus for honest completion) specifically designed to surface silent bugs that students experience but never report.

## WORKSHOPS (required reading)

- [Introduction to Nmap](../nmap101.md)
- [tcpdump & BPF Rules: Zero to Hero](../workshops/tcpdump_workshop_guide.md)
- [Operation XTABAY — Metasploit: Zero to Hero](../workshops/metasploit_workshop.md)
- [Operation ZOLOTO — Rainbow Tables & RainbowCrack](../workshops/rainbowcrack_workshop.md)

---

## 1-STUDENT DELIVERY — INTERACTION MODEL

See [`interaction_model.md`](interaction_model.md) for the full week-to-week interaction cadence adapted for a single-student cohort: daily 3-hour research block structure, the two oral formats (THE BRIEF on Mondays / THE DEBRIEF on Thursdays), solo accountability mechanisms, and the escalation protocol.

---

## HACK THE BOX (HTB)

Optional but recommended. Student subscription is $8 USD/month. Use it to keep your skills sharp between sessions. The intensive pace means you'll have less in-class time for exploration — HTB is your supplementary playground.

---

## SANS INTERNET STORM CENTER (ISC)

Read the daily ISC diaries throughout the term: <https://isc.sans.edu/>. Quiz questions during oral defenses may draw from current events covered in the diaries.

---

## CERTIFICATIONS

This course aligns with **TestOut Ethical Hacker Pro (CompTIA)** and **EC-Council Certified Ethical Hacker (CEH)**. Successful completion of this course represents meaningful preparation for both certifications.

---

## GITHUB REPO

Course repo: <https://github.com/UAMayab/infosec>. Clone it on Day 1 and `git pull` before every class. VM definitions, lab READMEs, and submission templates all live here.

**These VMs are insecure by definition. Do not expose them to the Internet.**
