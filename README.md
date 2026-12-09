<img src="banner_head.png" align="right" width="280" alt="DEFCON-style hacker workstation banner" />

### Anahuac Mayab University 
### Information Technology and Digital Business Engineering 
### Cybersecurity – Spring 2027 

### Semester: January 11 – May 7, 2027

### Professor Miguel A. Guirao Aguilera. MGTI, GCIH, CC, GitHub Fundamentals. 
### e-mail: miguel.guirao@anahuac.mx 

#### Office Hours: Zoom, Monday & Friday, 30 min after class.

---

## CONTENTS

- [Introduction](#introduction)
- [Course Schedule](#course-schedule)
- [Grading](#grading)
  - [What each piece is](#what-each-piece-is)
  - [Teams](#teams)
  - [Rules](#rules)
  - [Required setup](#required-setup)
  - [How to use AI in this class](#how-to-use-ai-in-this-class)
- [Workshops](#workshops)
- [References](#references)
- [Class Resources](#class-resources)
- [Certification — EC-Council CEH v13](#certification--ec-council-certified-ethical-hacker-ceh-v13)
- [History](#history)

---

# Cybersecurity – Spring 2027 
## INTRODUCTION 

Welcome to your journey into the essential field of cybersecurity. In our increasingly digital world, where everything from personal communications to critical infrastructure depends on interconnected systems, understanding how to protect information and technology has never been more important. This course will equip you with the fundamental knowledge and skills needed to navigate the complex landscape of digital security. 

---

## COURSE SCHEDULE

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
| 15 | Apr 19 – 23 | Review: integration of all eight course objectives, plus capstone labs | — |
| 16 | Apr 26 – 30 | Research project | — |
| 17 | May 3 – 7 | 🏁 **FINAL EXAM** | — |

**Readings** point to Book 1 (Sohaib, *Ethical Hacker’s Certification Guide, CEH v11*) in the [References](#references) section. The modules themselves follow the EC-Council CEH v13 material provided by your instructor.

---

## GRADING

Your final grade has three components, set by Anáhuac Mayab:

| Component | Weight | Teaching weeks | Exam |
|---|---|---|---|
| **Midterm I** | 20% | Weeks 1–5 | Week 6 |
| **Midterm II** | 20% | Weeks 7–10 | Week 14 |
| **Final** | 60% | Week 13, Week 15 (capstone labs) and Week 16 (research project) | Week 17, covers the whole course |

Every component is made of the **same five pieces**:

| Piece | Midterm I | Midterm II | Final | Course total |
|---|---|---|---|---|
| **Labs** | 4 | 4 | 4 | 12% |
| **Micro-checks** | 2 | 2 | 2 | 6% |
| **Weekly quizzes** | 2 | 2 | 2 | 6% |
| **Reading & discussion threads** | 2 | 2 | 2 | 6% |
| **Exam** | 10 | 10 | 50 | 70% |
| **Total** | **20** | **20** | **60** | **100%** |

Within a component, each piece is split equally among its items (for example, every lab in Midterm I is worth the same).

### What each piece is

**Labs.** Hands-on exercises you do in a virtual environment on your own computer: scan, exploit, capture, crack, defend. There are two per teaching week, plus two capstone labs in Week 15. Each lab is graded with the **rubric at the top of its lab sheet**. You submit a **Markdown report** with screenshots, your **personal tokens** (unique to you, they appear only when you really complete the lab) and your **terminal session logs** (`script`). A token counts only if your session log shows how you got it. **A report with no valid token at all scores 0**, and a token that belongs to someone else scores 0 for the whole lab.

**Micro-checks.** Short, unannounced oral checks in class. A few students are called at random in each session and asked to share their terminal and explain their last command, in about 2 minutes. Calls are random without replacement, so everyone is called once before anyone is called twice. Each call is scored full, half or 0, and your score is the average of your calls. A call scored 0 also voids the points of the lab being discussed.

**Weekly quizzes.** Five questions, live and timed (5–7 minutes), taken in class on the class quiz server with your camera on. They are based on that week's modules and are low-stakes practice for the proctored CEH certification exam.

**Reading & discussion threads.** A weekly pair of writing tasks based on the week's chapters:
- **Critique the AI:** ask an AI about the week's topic, find **two mistakes or missing countermeasures** in its answer, and prove one of them with a command in your lab.
- **Discussion thread:** answer the week's discussion question in your own words.
- End with a short **AI-use note**: what you asked, what you verified, and what the AI got wrong.

**Exam.** The big, live assessment at the end of each component.
- **Midterm exam (I and II):** a ~60-minute **live practical** in a fresh virtual environment over Zoom, camera on, while you narrate your work aloud (7 pts). It is followed by a 3-minute **individual check** on one lab step from that period (3 pts).
- **Final exam:** a **team practical**, a 48-hour take-home CTF (Mon May 3 – Wed May 5) where every member works on their own instance and earns their own token (25 pts), then a **team defense**: a 10-minute presentation, then 3 minutes of questions for each member individually (15 pts), plus the **team research project** (10 pts). The practical earns credit only if you pass the individual questions.

### Teams

You will form teams of 3 in Weeks 1–2. Teams study together and share the final practical, the research project and the defense. **Grading is individual:** every student runs their own lab instance, earns their own tokens and answers their own questions.

### Rules

- **No late submissions.** A deadline is final.
- **No re-submissions.** Your first submission is the one that is graded.
- **Absent = 0.** If you are absent for a live quiz, a micro-check call, an exam or a defense, you get a 0 for it.
- **Justified absences.** If your absence is justified under the university policy, you get a new opportunity for the missed item, following the university's procedure and documentation requirements.

### Required setup

Your computer must run **Ubuntu Linux or Kali Linux** as the host operating system. Labs run in virtual environments on that host, and no lab is graded on any other setup. Requirements and instructions: [Create/Update your Lab Environment](lab_environment/README.md).

### How to use AI in this class

Think of AI as a co-pilot, never the pilot. Use it the way you would use a good teaching assistant: to explain a concept in different words, to suggest what to try next when you are stuck, to help you read an error message, to quiz you before an exam, and to challenge your reasoning. Do not use it to do the work for you. Pasting a task into an AI and submitting what comes back, or running commands you could not explain, is autopilot, and it leaves you with a grade but no skill. A simple test before you submit anything: can you explain every line of it to me, live, in your own terminal, without the AI? If not, you are not done. AI also gets security wrong with total confidence, with invented flags, outdated syntax and missing countermeasures, so treat every answer as a claim to test in your own lab, never as a fact. Tell me how you used it: written assignments end with a short note on what you asked, what you verified, and what the AI got wrong. In this class that is not a confession, it is part of the skill. The course is built so that the work only counts if you can do it and explain it yourself: personal lab tokens, random checks in class, and live practicals.

---

## WORKSHOPS

| ID | Workshop | Description |
|---|---|---|
| WS-01 | [Introduction to Nmap](workshops/nmap101.md) | Host discovery, port scanning, and NSE scripts with the network mapper. |
| WS-02 | [Operation CENOTE — Netcat: The Swiss Army Knife of Hacking](workshops/netcat_workshop.md) | Chat, file transfer, port scanning, banner grabbing, and reverse shells with netcat. |
| WS-03 | [tcpdump & BPF Rules: Zero to Hero](workshops/tcpdump_bpf/tcpdump_workshop_guide.md) | Capture and filter packets from the command line with tcpdump and BPF expressions. |
| WS-04 | [tcpdump: Practical Use Cases](workshops/tcpdump_bpf/tcpdump_use_cases.md) | Port-scan detection, monitoring your own attack traffic, and service troubleshooting with tcpdump. |
| WS-05 | [Scapy: Packet Crafting & Analysis](workshops/scapy/scapy_workshop_guide.md) | Craft, send, receive, and dissect packets in Python with Scapy. |
| WS-06 | [Scapy: Practical Use Cases](workshops/scapy/scapy_use_cases.md) | Port-scan analysis, packet crafting for pentests, and active network debugging with Scapy. |
| WS-07 | [Operation XTABAY — Metasploit: Zero to Hero](workshops/metasploit_workshop.md) | Recon, initial access on Linux and Windows targets, Meterpreter, post-exploitation, and msfvenom. |
| WS-08 | [Operation Lazarus Protocol — Metasploit Workshop Series](workshops/metasploit/README.md) | Story-driven Red Team series in Bronze, Silver, and Gold tiers against Linux and Windows targets. |
| WS-09 | [Operation ZOLOTO — Rainbow Tables & RainbowCrack](workshops/rainbowcrack_workshop.md) | Generate, sort, and crack with rainbow tables (`rtgen`, `rtsort`, `rcrack`), then discuss the defenses. |
| WS-10 | [Operation DARK SOCKET — Netstat: Hunt Malicious Connections Like a Blue Teamer](workshops/netstat_workshop.md) | Spot suspicious connections with netstat on Linux and Windows, plus a Blue Team detection playbook. |
| WS-11 | [Operation OPEN SOCKET — ss: The Network Analyst's Scalpel](workshops/ss_workshop.md) | Inspect and filter sockets with `ss`, the modern replacement for netstat. |
| WS-12 | [Operation IRON CURTAIN — Firewalls, UFW, and the Art of Firewalking](workshops/ufw_firewalking_workshop.md) | Build and manage UFW rules, map them from the outside with firewalking, then harden and detect. |

---

## REFERENCES

The course content comes from the **EC-Council CEH v13** material that your instructor provides. The books below are **references only**: use them to go deeper or to see a topic explained a second way. Wherever this syllabus points you to a book for a CEH topic, use **Book 1** (the CEH v11 guide). Each entry links to the online copy in the Anáhuac Mayab library.

1. Sohaib, M. (2024). Ethical Hacker’s Certification Guide (CEHv11): A Comprehensive Guide on Penetration Testing Including Network Hacking, Social Engineering, and Vulnerability Assessment (1st ed.). BPB Publications. · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/1ba9mrg/cdi_walterdegruyter_marc_9789391392161)
2. Maurushat, A. (2024). Ethical Hacking. University of Ottawa Press. https://doi.org/10.1515/9780776627922 · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/1ba9mrg/cdi_walterdegruyter_marc_9780776627922)
3. Roytman, M., & Bellis, E. (2023). Modern Vulnerability Management: Predictive Cybersecurity (1st ed.). Artech House. · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/narncn/alma994333822805016)
4. DeForge, T. (2024). Ultimate Penetration Testing with Nmap: Master Cybersecurity Assessments for Network Security, Monitoring, and Scanning Using Nmap (1st ed.). Orange Education Pvt Ltd. · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/narncn/alma994374316205016)
5. Khawaja, G. (2021). Kali Linux Penetration Testing Bible (1st ed.). Wiley. · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/narncn/alma994332931005016)
6. Jaswal, N. (2018). Mastering Metasploit: Take Your Penetration Testing and IT Security Skills to a Whole New Level with the Secrets of Metasploit (3rd ed.). Packt Publishing. · [📚 Read it in the Anáhuac Mayab online library](https://anahuac.primo.exlibrisgroup.com/permalink/52ANAHUAC_INST/narncn/alma994341276205016)

---

## CLASS RESOURCES

- [Create/Update your Lab Environment](lab_environment/README.md): host requirements, how to build your semester lab environment in Week 1, and how to update it before each lab.
- [The AI Security Academy Labs](https://labs.theaisecacademy.com/): browser-based interactive labs and games. Learn Nmap in Ghostmap, and explore shells, encryption, the TCP/IP stack, and the cyber kill chain.

---

## CERTIFICATION — EC-Council Certified Ethical Hacker (CEH v13)

<img src="ecc_academia_logo.png" width="250" alt="EC-Council Academia logo" />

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

## HISTORY

- **Spring 2026**: January – May 2026
- **Summer 2026**: June 1 – July 3, 2026 (five-week intensive)
