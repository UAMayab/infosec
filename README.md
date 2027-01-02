<img src="banner_head.png" align="right" width="280" alt="DEFCON-style hacker workstation banner" />

### Anahuac Mayab University 
### Information Technology and Digital Business Engineering 
### Cybersecurity – Spring 2027 

### Semester: January 11 – May 7, 2027

### Professor Miguel A. Guirao Aguilera. MGTI, GCIH, CC, GitHub Fundamentals. 
### e-mail: miguel.guirao@anahuac.mx 

#### Office Hours: By appointment only.

---

## CONTENTS

- [Introduction](#introduction)
- [Course Schedule](#course-schedule)
- [Grading](#grading)
  - [What each piece is](#what-each-piece-is)
  - [Teams](#teams)
- [Course Policies](#course-policies)
- [Workshops](#workshops)
- [References](#references)
- [Class Resources](#class-resources)
- [Certification — EC-Council CEH v13](#certification--ec-council-certified-ethical-hacker-ceh-v13)
- [History](#history)

---

# Cybersecurity – Spring 2027 
## INTRODUCTION 

Every system you rely on, from your phone to a hospital network, was built by people, and anything built by people can be broken by people. In this course you learn to do the breaking **legally, ethically, and with permission**, so you can find weaknesses before a real attacker does. Over 17 weeks you follow the five phases of an attack (reconnaissance, scanning, gaining access, maintaining access, and clearing tracks) using the EC-Council **Certified Ethical Hacker (CEH v13)** curriculum, and for every attack you also learn the countermeasure that stops it. You learn by doing: you build your own lab environment, work from the Linux command line with open-source tools such as Nmap, tcpdump, Scapy, and Metasploit, and write up what you find the way a professional penetration tester would. The goal is not to memorize commands but to **analyze**: to look at an unfamiliar system, decide what to try, and explain what the evidence means. Everything you practice here is for use only on systems you own or are authorized to test.

---

## COURSE SCHEDULE

Spring 2027 runs **Monday, January 11 – Friday, May 7, 2027**: 17 weeks, including a two-week Semana Santa / Pascua break.

| Week | Dates | CEH Modules / Activity | Readings |
|---|---|---|---|
| 1 | Jan 11 – 15 | **01** Introduction to Ethical Hacking · **02** Footprinting and Reconnaissance | **01** Ch. 1 Cyber Security, Ethical Hacking, and Penetration Testing · **02** Ch. 4 Reconnaissance |
| 2 | Jan 18 – 22 | **03** Scanning Networks · **04** Enumeration | **03** Ch. 6 Scanning Networks · **04** Ch. 7 Enumeration |
| 3 | Jan 25 – 29 | **05** Vulnerability Analysis · **06** System Hacking | **05** Ch. 8 Vulnerability Assessment · **06** Ch. 9 System Hacking |
| 4 | Feb 1 – 5 | **07** Malware Threats · **08** Sniffing | **07** Ch. 9, section *Backdoor Entry – Trojans* only (for the rest, use the CEH v13 material provided in class) · **08** not covered in Book 1: use the CEH v13 material provided in class |
| 5 | Feb 8 – 12 | **09** Social Engineering · **10** Denial-of-Service | **09** Ch. 5 Social Engineering · **10** not covered in Book 1: use the CEH v13 material provided in class |
| 6 | Feb 15 – 19 | Catch-up and review for Midterm I (Modules 01–10) | — |
| 7 | Feb 22 – 26 | 📝 **MIDTERM I: Tuesday, February 23** · **11** Session Hijacking · **12** Evading IDS, Firewalls, and Honeypots | **11** Ch. 10 Session Hijacking · **12** Ch. 17 Evading Security Measures (IDS and IPS only; for firewalls and honeypots, use the CEH v13 material provided in class) |
| 8 | Mar 1 – 5 | **13** Hacking Web Servers · **14** Hacking Web Applications | **13** Ch. 11 Web Server Hacking · **14** Ch. 12 Web Application Hacking |
| 9 | Mar 8 – 12 | **15** SQL Injection · **16** Hacking Wireless Networks | **15** no separate chapter in Book 1: use the CEH v13 material provided in class · **16** Ch. 13 Hacking Wireless Networks |
| 10 | Mar 15 – 19 | **17** Hacking Mobile Platforms · **18** IoT and OT Hacking | **17** Ch. 14 Hacking Mobile Platforms · **18** Ch. 15 Hacking Cloud, IoT, and OT Platforms (IoT and OT sections) |
| 11 | Mar 22 – 26 | 🌴 *Break: Semana Santa* | — |
| 12 | Mar 29 – Apr 2 | 🌴 *Break: Pascua* | — |
| 13 | Apr 5 – 9 | **19** Cloud Computing · **20** Cryptography | **19** Ch. 15 Hacking Cloud, IoT, and OT Platforms (cloud sections) · **20** Ch. 16 Cryptography |
| 14 | Apr 12 – 16 | Review: integration of all eight course objectives | — |
| 15 | Apr 19 – 23 | Capstone labs | — |
| 16 | Apr 26 – 30 | 📝 **MIDTERM II: Tuesday, April 27** · Research project | — |
| 17 | May 3 – 7 | 🏁 **FINAL TEAM PROJECT** (the engineering college sets the date of the team defense) | — |

**Readings** are chapters of Book 1 (Sohaib, *Ethical Hacker’s Certification Guide, CEH v11*) in the [References](#references) section; chapter numbers and titles are those of the book’s table of contents. Book 1 is a reference, not the course syllabus: the modules follow the EC-Council CEH v13 material provided by your instructor, and where Book 1 has no chapter for a module, that material is your reading.

---

## GRADING

Your final grade has three components, set by Anáhuac Mayab. **Each component is graded out of 100 points.** Brightspace then weights each one: your final grade = 30% of Midterm I + 30% of Midterm II + 40% of the Final.

| Component | Weight in final grade | Teaching weeks | Exam |
|---|---|---|---|
| **Midterm I** | 30% | Weeks 1–5 | **Tuesday, February 23** (Week 7) |
| **Midterm II** | 30% | Weeks 7–10, Week 13 and Week 15 (capstone labs) | **Tuesday, April 27** (Week 16) |
| **Final (team project)** | 40% | Week 16 (research project) | Team defense, on the date set by the engineering college |

Each **midterm** is made of the **same four pieces**. The **Final is different**: it is a **team project**, graded as one single item out of 100 and worth 40% of your final grade, so it is not split into pieces.

| Piece | Midterm I (of 100) | Midterm II (of 100) | Share of final grade |
|---|---|---|---|
| **Labs** | 25 | 25 | 15% |
| **Micro-checks** | 10 | 10 | 6% |
| **Weekly quizzes** | 15 | 15 | 9% |
| **Exam** | 50 | 50 | 30% |
| **Midterms total** | **100** | **100** | **60%** |

The other **40%** is the Final team project.

Within a midterm, each piece is split equally among its items (for example, every lab in Midterm I is worth the same).

### What each piece is

**Labs.** Hands-on exercises you do in a virtual environment on your own computer: scan, exploit, capture, crack, defend. There are two per teaching week, plus two capstone labs in Week 15. Each lab is graded with the **rubric at the top of its lab sheet**. You submit a **Markdown report** with screenshots, your **personal tokens** (unique to you, they appear only when you really complete the lab) and your **terminal session logs** (`script`). A token counts only if your session log shows how you got it. **A report with no valid token at all scores 0**, and a token that belongs to someone else scores 0 for the whole lab. Every report also has short AI sections, graded in the lab rubric: **Critique the AI** (not in Lab 0, which is exempt) (ask an AI about the lab's topic, find **two mistakes or missing countermeasures** in its answer, and prove one of them with a command in your lab) and an **AI-use note** (what you asked, what you verified, what the AI got wrong).

**Micro-checks.** Short, unannounced oral checks in class. Three students are called in each session and asked to share their terminal and explain their last command, in about 2 minutes. **Two are drawn at random, with replacement:** every student is in the draw every time, so you can be called in consecutive sessions and you cannot know when your turn will come. **The third follows the class roster in order of last name,** picking up each session where the previous one stopped, so every student is called regularly over the semester. Be ready to explain your work at any time. Each call is scored full, half or 0, and your score is the average of your calls. A call scored 0 also voids the points of the lab being discussed.

**Weekly quizzes.** Five questions, live and timed (5–7 minutes), taken in class on the class quiz server with your camera on. They check that you did the week's reading and understood its modules, and they are practice for the proctored CEH certification exam.

**Exam.** The big, live assessment at the end of each midterm.
- **Midterm exam (I and II):** a ~60-minute **live practical** in a fresh virtual environment over Zoom, camera on, while you narrate your work aloud (35 pts). It is followed by a 3-minute **individual check** on one lab step from that period (15 pts).
- **Final (team project):** graded as a single item out of 100 with one rubric, published in the project brief. The project ends with a **team defense**: a 10-minute presentation, then 3 minutes of questions for each member individually. Your team carries the project, and every member is still questioned individually: the project earns credit only if you pass the individual questions.

### Teams

You will form teams of 3 in Weeks 1–2. Teams study together and share the Final team project. **Grading is individual:** every student runs their own lab instance, earns their own tokens and answers their own questions.

---

## COURSE POLICIES

All course policies live in one file: **[policies.md](policies.md)**. Read it in Week 1. It is the only place where they are written, so there is nothing to compare or reconcile.

- [Ethical and legal use](policies.md#ethical-and-legal-use): what you may and may not attack, and what to do if you find something real.
- [Academic integrity](policies.md#academic-integrity): tokens, logs, fabrication and citing your sources.
- [How to use AI in this class](policies.md#how-to-use-ai-in-this-class): AI as a co-pilot, never the pilot.
- [Deadlines, absences, attendance and appointments](policies.md#deadlines-absences-attendance-and-appointments): lab deadlines, late work, absences, attendance, camera, grade questions and how to book office hours.
- [Required setup](policies.md#required-setup): the host operating system your labs must run on.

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
