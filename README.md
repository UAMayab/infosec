<img src="banner_head.png" align="right" width="280" alt="DEFCON-style hacker workstation banner" />

# Anahuac Mayab University 
## Information Technology and Digital Business Engineering 
## Cybersecurity – Spring 2026 

### Book: Maurushat, Alana. Ethical Hacking. Ottawa, Ontario: University of Ottawa Press, 2019. Web. 
### Professor Miguel A. Guirao Aguilera. MGTI, GCIH, CC, GitHub Fundamentals. 
### e-mail: miguel.guirao@anahuac.mx 

#### Office Hours: Zoom, Monday & Friday, 30 min after class.

---

## 🟢 Now Running — Summer 2026 (Intensive)

A **5-week intensive version** of this course runs June 1 — July 3, 2026.
Daily M–F, oral defense on every lab, single midterm + final.

➡ **[Open the Summer 2026 syllabus](summer2026/README.md)**

The Summer 2026 build includes a fresh narrative arc — CipherWatch
Intelligence engagements across AEGIS Energy, VITALIS Healthcare, and
the BOSPHORUS Collective — with rewritten Lab 9, Lab 11, Lab 12,
midterm, and final exam. Lab 0 / 7 / 8 / 10 are reused as-is.

---

# Cybersecurity – Spring 2026 
## INTRODUCTION 

Welcome to your journey into the essential field of cybersecurity. In our increasingly digital world, where everything from personal communications to critical infrastructure depends on interconnected systems, understanding how to protect information and technology has never been more important. This course will equip you with the fundamental knowledge and skills needed to navigate the complex landscape of digital security. 

## WORKSHOPS
- [Introduction to Nmap](nmap101.md)
- [tcpdump & BPF Rules: Zero to Hero](workshops/tcpdump_workshop_guide.md)
- [tcpdump: Practical Use Cases](workshops/tcpdump_use_cases.md)
- [Operation ZOLOTO — Rainbow Tables & RainbowCrack](workshops/rainbowcrack_workshop.md)
- [Operation XTABAY — Metasploit: Zero to Hero](workshops/metasploit_workshop.md)
- [Operation CENOTE — Netcat: The Swiss Army Knife of Hacking](workshops/netcat_workshop.md)
- [Operation DARK SOCKET — Netstat: Hunt Malicious Connections Like a Blue Teamer](workshops/netstat_workshop.md)
- [Operation OPEN SOCKET — ss: The Network Analyst's Scalpel](workshops/ss_workshop.md)


## VM LABS

| Lab | Title | Description |
|-----|-------|-------------|
| [Lab 0](vm_labs/lab0/README.md) | Nmap Workshop — Vulnerable VM | Introduction to network scanning and service enumeration with Nmap against a purpose-built vulnerable target |
| [Lab 1](vm_labs/lab1/README.md) | Web Exploitation & Reconnaissance | Vulnerability assessment and exploitation fundamentals using web-based attack techniques |
| [Lab 2](vm_labs/lab2/README.md) | Energía Marina — Web Exploitation | Scenario-driven web exploitation lab targeting a fictional industrial company |
| [Lab 3](vm_labs/lab3/README.md) | Liverpul Corp — Vulnerable VM | General-purpose vulnerable VM environment for security testing and practice |
| [Lab 4](vm_labs/lab4/README.md) | Lab 4 | Hands-on security lab with a custom vulnerable VM |
| [Lab 5](vm_labs/lab5/README.md) | Web Exploitation with DVWA | OWASP Top 10:2025 — exploit SQLi, XSS, CSRF, file upload, and command injection against DVWA |
| [Lab 6](vm_labs/lab6/README.md) | Malware Triage with VirusTotal | Triage 10 real-world file hashes using VirusTotal and produce a written incident analyst report |
| [Lab 7](vm_labs/lab7/README.md) | Password Cracking with John the Ripper and Hashcat | Extract Linux shadow hashes and Windows NTLM hashes via reverse shell, then crack them with John and hashcat |
| [Lab 8](vm_labs/lab8/README.md) | Firewall Hardening with UFW and iptables | Configure and harden a Linux firewall using UFW and iptables rules on a purpose-built VM |
| [Lab 9](vm_labs/lab9/README.md) | Operation VAULT BREACH — Web App Security CTF | Capture 10 flags by exploiting OWASP Top 10:2025 vulnerabilities in a Node.js banking application |
| [Lab 10](vm_labs/lab10/README.md) | Web Application Security Field Guide | DVWA exploitation reference covering 12 vulnerabilities with Purple Team analysis and payload cheat sheets |
| [Lab 11](vm_labs/lab11/README.md) | Operation AIRWAVE — Wardriving & WiFi Security Assessment | Passive wireless survey using aircrack-ng suite and gpsd; classify network security posture and deliver a professional assessment report |
| [Lab 12](vm_labs/lab12/README.md) | Operation VELVET LOCK — TLS Hardening with OpenSSL & Apache | Generate keys and self-signed certificates, configure HTTPS on Apache, enforce redirect and HSTS, harden cipher suites, and compare plaintext vs encrypted traffic captures |


## EXAMS
- [Midterm #1](exams/midterm1/README.md)
- [Midterm #2 — Operation SILENT WATCH](exams/midterm2/README.md)
- [Final Exam — Operation GHOST SIGNAL](exams/final/README.md)

## QUIZ SERVER
The IP address of the server is provided by Brightspace.
- [Online Quiz Server](chat_README.md)

## CERTIFICATIONS 

This course is designed according to the exam objectives of two entry-level security certifications that are very popular in the market. This course is designed to prepare you to pass the TestOut Ethical Hacker Pro (CompTIA) and EC-Council Certified Ethical Hacker certifications. This certification measures not just what you know, but what you can do to evaluate a system's security and make recommendations to make the system more secure. 


## TABLE OF CONTENT 

### Midterm I 

#### Unit 1: 
- Introduction to Ethical Hacking. 
- Introduction to Penetration Testing. 
- Social Engineering & Physical Security. 

#### Unit 2:
- Reconnaissance
- Scanning
- Enumeration
- Analyze Vulnerabilities

### Midterm II

#### Unit 3: 
- System Hacking.
- Malware.

#### Unit 4: 
- Sniffers, Session Hijacking and Denial of Service (DoS).
- Intrusion Detection Systems (IDS), Firewalls & Honeypots.
- Web Servers, Web Applications, and SQL Injections.

#### Unit 5: 
- Wi-Fi, Bluetooth, and Mobile Devices.
- Cloud Computing and Internet of Things (IoT).
- Cryptography.

## GRADING 

In general, your final grading is calculated in the following way:  

| Term | Percentage |
|-----------|------------|
| Midterm 1 | 30% |
| Midterm 2	| 30% |
| Final		| 40% |

 

Midterms grading: 

| Component | Percentage |
|-----------|------------|
| Quizzes	|	10% |
| VM-based Labs	| 10% |
| Hack the Box	|	15% |
| Midterm Project | 25% |

 

Final Project 

    To be defined. 

 

## GITHUB REPO 

This course has a strong hands-on component where the student can experiment with the concepts, technologies, and tools to hack different systems. These environments are VM-based and insecure by definition, this means that you should not expose them to the Internet. These VM’s will a LAN IP address assigned during boot time and according to your own LAN environment. 

The definition of all these VMs will be found at our class repo on Github, https://github.com/UAMayab/infosec  

You should clone the repo and make sure that you always have the most up to date one. 

These definitions are self-contained; they will have all the instructions that you need to start them and begin working on them. 

## HACK THE BOX (HTB) 

This is the first time that I am including this excellent resource in a class, Hack the Box (https://www.hackthebox.com/). I highly recommend HTB if you decide to move forward into Cybersecurity as a professional career or just for fun. I use it to keep my skills sharp. 

HTB offers an Academy, a Lab and a Capture the Flag component. With your free account, you have access to the Academy and Labs. In this class we will be using the Labs. Every week I will assign a couple of Labs for you to complete. You can work on them individually or in a team, but evidence of completion will be individually. 

You will have a lot of fun working with the HTB Labs!! Student subscription is just 8 dlls BTW! 

 
## QUIZZES 

We will have quizzes along the class or at the beginning of a class, and an end of midterm quiz too. These quizzes are based on the content discussed in class, readings, and book chapters that request you to read. 

 
## PROJECTS 

All projects, either midterm or final projects, are optionally done in teams of two students. That is, either you work alone, or with somebody else and NO MORE. I guess in this class that there will be a blessed person who will be working alone. The content of the projects will be detailed at least two weeks before the due date. 


## SANS INTERNET STORM CENTER (ISC) 

The next assignment includes a weekly reading of the SANS Internet Storm Center Diaries every day, starting from Jan 12th 2026. This activity is due every Sunday. What is expected from you? 
To read every single diary entry for the corresponding week. Pick any one of your interests. 

Do research on that topic to go a little deeper. Create a video presentation to share your findings and have a discussion (<= 7 min). The grading for this activity falls under the Quizzes section. Quiz questions will arise from the diaries. 

URL: https://isc.sans.edu/ 

 
## MIDTERMS DATES
| Term | Date |
|------|------|
| Midterm I | March 2dn. Midnight. |
| Midterm II | May 3rd. Midnight. |
| Final | TBD |


## Additional Materials
- [Cyber Security Advanced Ethical Hacking](https://www.virginiacyberrange.org/courseware/cyber-security-advanced-ethical-hacking)
- [Social Engineering and Phishing](https://cltc.berkeley.edu/about-us/citizen-clinic/citizen-clinic-cybersecurity-education-center/social-engineering-and-phishing/)
- [Social-Engineer Framework](https://www.social-engineer.org/framework/general-discussion/)
- [Security Trough Education](https://www.social-engineer.org/)
- [Education & Awareness](https://security.berkeley.edu/education-awareness)
- [Phishing](https://phishingquiz.withgoogle.com/)
- [NICCS](https://niccs.cisa.gov/)
- [Try Cyber](https://trycyber.us/challenges/)
- [CISCO Networking Academy](https://www.netacad.com/)
- []()
