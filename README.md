<img src="banner_head.png" align="right" width="280" alt="DEFCON-style hacker workstation banner" />

# Anahuac Mayab University 
## Information Technology and Digital Business Engineering 
## Cybersecurity – Spring 2027 

### Semester: January 11 – May 7, 2027

### Book 1: EC-Council. Ethical Hacking and Countermeasures (CEH v13), Volumes 1–4. 
### Book 2 (reference): Maurushat, Alana. Ethical Hacking. Ottawa, Ontario: University of Ottawa Press, 2019. Web. 
### Professor Miguel A. Guirao Aguilera. MGTI, GCIH, CC, GitHub Fundamentals. 
### e-mail: miguel.guirao@anahuac.mx 

#### Office Hours: Zoom, Monday & Friday, 30 min after class.

---

# Cybersecurity – Spring 2027 
## INTRODUCTION 

Welcome to your journey into the essential field of cybersecurity. In our increasingly digital world, where everything from personal communications to critical infrastructure depends on interconnected systems, understanding how to protect information and technology has never been more important. This course will equip you with the fundamental knowledge and skills needed to navigate the complex landscape of digital security. 

---

## CERTIFICATION — EC-Council Certified Ethical Hacker (CEH v13)

Starting in Spring 2027, this course follows the **EC-Council Academia lesson plan for the Certified Ethical Hacker (CEH) v13**.

CEH is EC-Council's vendor-neutral certification for offensive security. It shows that you can think like an attacker and work like a professional. You learn the five phases of ethical hacking (**reconnaissance, scanning, gaining access, maintaining access, and clearing tracks**), and for every attack you also learn the **countermeasure** that defends against it. Think of it as a driver's license for penetration testing: it doesn't make you an expert, but it shows you know how the vehicle works and the rules of the road.

Version 13 covers **20 modules**, from footprinting and network scanning through web, wireless, mobile, IoT/OT, and cloud attacks to cryptography. It also brings **AI-driven techniques** into each phase of the hacking process.

| Credential | Format |
|---|---|
| **CEH (exam 312-50)** | 125 multiple-choice questions · 4 hours |
| **CEH Practical** | 20 hands-on challenges in a live cyber range · 6 hours |
| **CEH Master** | Pass both exams |

Exam details can change, so check [EC-Council's official CEH exam page](https://www.eccouncil.org/train-certify/about-the-ceh-exam/) before you register.

> 🛡️ **Ethics first.** Every technique in this course is practiced only with written authorization, inside lab environments you own or have explicit permission to test. The difference between an ethical hacker and a criminal is the permission slip.

---

## TABLE OF CONTENT

Spring 2027 runs **Monday, January 11 – Friday, May 7, 2027**: 17 weeks, including a two-week Semana Santa / Pascua break.

| Week | Dates | CEH Modules / Activity | Readings |
|---|---|---|---|
| 1 | Jan 11 – 15 | **01** Introduction to Ethical Hacking · **02** Footprinting and Reconnaissance | Vol. 1 — Ch. 1–2 |
| 2 | Jan 18 – 22 | **03** Scanning Networks · **04** Enumeration | Vol. 1 — Ch. 3–4 |
| 3 | Jan 25 – 29 | **05** Vulnerability Analysis · **06** System Hacking | Vol. 1 — Ch. 5 · Vol. 2 — Ch. 1 |
| 4 | Feb 1 – 5 | **07** Malware Threats · **08** Sniffing | Vol. 2 — Ch. 2–3 |
| 5 | Feb 8 – 12 | **09** Social Engineering · **10** Denial-of-Service | Vol. 2 — Ch. 4–5 |
| 6 | Feb 15 – 19 | 📝 **MIDTERM I** | — |
| 7 | Feb 22 – 26 | **11** Session Hijacking · **12** Evading IDS, Firewalls, and Honeypots | Vol. 3 — Ch. 1–2 |
| 8 | Mar 1 – 5 | **13** Hacking Web Servers · **14** Hacking Web Applications | Vol. 3 — Ch. 3–4 |
| 9 | Mar 8 – 12 | **15** SQL Injection · **16** Hacking Wireless Networks | Vol. 3 — Ch. 5 · Vol. 4 — Ch. 1 |
| 10 | Mar 15 – 19 | **17** Hacking Mobile Platforms · **18** IoT and OT Hacking | Vol. 4 — Ch. 2–3 |
| 11 | Mar 22 – 26 | 🌴 *Break: Semana Santa* | — |
| 12 | Mar 29 – Apr 2 | 🌴 *Break: Pascua* | — |
| 13 | Apr 5 – 9 | **19** Cloud Computing · **20** Cryptography | Vol. 4 — Ch. 4–5 |
| 14 | Apr 12 – 16 | 📝 **MIDTERM II** | — |
| 15 | Apr 19 – 23 | Review: integration of all eight course objectives | — |
| 16 | Apr 26 – 30 | Research project | — |
| 17 | May 3 – 7 | 🏁 **FINAL EXAM** | — |

**Readings** refer to Book 1, *Ethical Hacking and Countermeasures* (EC-Council): Vol. 1 *Ethical Hacking Concepts and Methodology* · Vol. 2 *Attack Vectors and Countermeasures* · Vol. 3 *Web Attacks and Defense* · Vol. 4 *Infrastructure Security Threats and Controls*.

---

## HISTORY

This is the third delivery of the course. The materials from earlier terms are kept in the repository history. The links below point to the [last snapshot that contains them](https://github.com/UAMayab/infosec/tree/0cb152c62c51f8c9d543f9f0f376fae5d094b7ae).

### Spring 2026: Ethical Hacking Foundations

The first delivery was a full semester built around Maurushat's *Ethical Hacking* and aligned with the **TestOut Ethical Hacker Pro (CompTIA)** and **EC-Council CEH** exam objectives. Content was organized into five units across two midterms and a final:

- **Units 1–2:** ethical hacking and pentesting intro, social engineering, reconnaissance, scanning, enumeration, vulnerability analysis
- **Units 3–5:** system hacking, malware, sniffing, session hijacking, DoS, IDS/firewalls/honeypots, web and SQL injection, Wi-Fi/Bluetooth/mobile, cloud and IoT, cryptography

Highlights:

- **13 Vagrant-based VM labs** ([Lab 0–12](https://github.com/UAMayab/infosec/tree/0cb152c62c51f8c9d543f9f0f376fae5d094b7ae/vm_labs)): Nmap, DVWA web exploitation, VirusTotal malware triage, John/hashcat password cracking, UFW/iptables hardening, *Operation VAULT BREACH* (OWASP Top 10:2025 banking CTF), *Operation AIRWAVE* (wardriving), and *Operation VELVET LOCK* (TLS hardening).
- **CLI workshops:** Nmap, tcpdump & BPF, *ZOLOTO* (RainbowCrack), *XTABAY* (Metasploit), *CENOTE* (Netcat), *DARK SOCKET* (netstat), *OPEN SOCKET* (ss).
- **[Exams](https://github.com/UAMayab/infosec/tree/0cb152c62c51f8c9d543f9f0f376fae5d094b7ae/exams):** Midterm I (full-scope recon and vulnerability assessment), Midterm II *Operation SILENT WATCH* (Snort IDS), and Final *Operation GHOST SIGNAL* (Year 3000 take-home CTF, 7 VMs, 6 flags, teams of two).
- **Beyond the lab:** weekly Hack The Box labs, weekly SANS Internet Storm Center diary research, and live quizzes over a netcat chat server.
- **Grading:** Midterm I 30% · Midterm II 30% · Final 40%.

📦 [Spring 2026 README snapshot](https://github.com/UAMayab/infosec/blob/0cb152c62c51f8c9d543f9f0f376fae5d094b7ae/README.md)

### Summer 2026: Five-Week Intensive

The second delivery compressed the course into **five weeks (June 1 – July 3, 2026)**: 25 online sessions, Monday to Friday. Kali Linux was the required attacker platform. To counter AI-assisted shortcuts, **every lab had a live oral defense** where each student re-ran an exploit on the real VM and explained it in their own words.

Highlights:

- **One storyline:** students worked as analysts at *CipherWatch Intelligence*, a fictional threat-intel firm, in engagements against AEGIS Energy, VITALIS Healthcare, and the BOSPHORUS Collective. The term alternated Red Team and Blue Team roles.
- **Rewritten labs:** Lab 9 *Operation HOLLOW POINT* (healthcare web CTF, 10 OWASP flags), Lab 11 *Operation OPEN AIR* (solo wardriving survey), Lab 12 *Operation LAST TRANSMISSION* (TLS hardening capstone). Labs 0, 7, 8, and 10 were reused from Spring.
- **Mirrored exams:** Midterm *Operation IRON CURTAIN* (Snort detection, Blue Team) and Final *Operation NIGHTCRAWLER* (APT CTF, 7 VMs, 6 MITRE-tagged flags, Red Team). Students defended against the same TTPs in Week 3 that they used offensively in Week 5.
- **Digital forensics module:** *Operation DEAD RECKONING*, three DFIR workshops on disk, log, and memory forensics.
- **Grading:** lab artifacts 20% · oral defenses 20% · midterm 25% · final 35%.

📦 [Summer 2026 syllabus and materials](https://github.com/UAMayab/infosec/tree/0cb152c62c51f8c9d543f9f0f376fae5d094b7ae/summer2026)

### Spring 2027: What Changes

The course moves from the book-based unit structure to the **EC-Council CEH v13 Academia curriculum**: 20 modules, four official textbook volumes, and weekly discussions, reading assignments, labs, and quizzes. The CEH plan's 12 weeks are spread across the 17-week semester, with two midterms, a research project, and a final. Maurushat's *Ethical Hacking*, the main book in 2026, stays on as a reference. The hands-on, CLI-first, ethics-first approach from the 2026 deliveries carries forward.
