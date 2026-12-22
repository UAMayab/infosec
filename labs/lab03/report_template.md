# Lab 03 — Operation HARBOR LIGHTS · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab03-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for a busy client: what you were asked to do, what you found, and the single most important thing they should fix or know.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T1 — banner of the unknown machine | `SACBE{...}` | | `lab03-1.log` |
| T2 — service the default scan missed | | | |
| T3 — UDP service | | | |
| T4 — software version of the shy machine | | | |
| T5 — title of a web page (Metasploit) | | | |
| ★ T6 — bonus (the door that trusts a number) | | | |

## 3. Walkthrough & Evidence

### 3.1 Part A — Who is out there?
```bash
# arp-scan, nmap -sn, ping, -PE, -PP
```
**Discovery table** (✔ = the method found it, ✘ = it did not)

| Machine | Name (reverse DNS) | `ping` | `-PE` | `-PP` | ARP | `-PS<port>` |
|---|---|---|---|---|---|---|
| | | | | | | |
| | | | | | | |
| | | | | | | |
| | | | | | | |
| | | | | | | |

(Use the last two columns for the server network in Part C. Write "n/a" where a method cannot work, and say why.)

### 3.2 Part B — Which doors are open?
```bash
# tcpdump + nmap -sS / -sT, nmap -p-, nmap -sU --top-ports 100, nc, curl
```
![SYN and connect scans seen by tcpdump](images/01-handshake.png)

**What the capture shows:** <which packets differ between the SYN scan and the connect scan>

**Port table** (complete it in Parts C and D)

| Machine | Port / protocol | State | Service | Version | Did the default scan show it? |
|---|---|---|---|---|---|
| | | | | | |
| | | | | | |
| | | | | | |
| | | | | | |
| | | | | | |
| | | | | | |

### 3.3 Part C — Behind the firewall
```bash
# nmap -sn, -PS, -Pn, --reason
```
| Port state | Example (machine, port) | Reason shown by nmap |
|---|---|---|
| open | | |
| closed | | |
| filtered | | |

**The firewall's rule, in one sentence:** <...>

| Port of `203.0.113.1` | TTL of the answer | What it means |
|---|---|---|
| 22 | | |
| 43 | | |
| 53 | | |
| 80 | | |

### 3.4 Part D — What is behind each door?
```bash
# nmap -sV, -O, --script ssl-cert; msfconsole
```
![Metasploit services table](images/02-msf-services.png)

| Machine | OS guess (and %) | Do I believe it? Why? |
|---|---|---|
| | | |
| | | |

**Names in the HTTPS certificate:** <...>

### 3.5 ★ Bonus — The door that trusts a number
**Why the rule fails, and what a correct rule would check:**

## 4. Analysis Questions

### Q1. "If it doesn't answer ping, it can't be found"
<Your answer. Explain *why*, compare, and point to your own evidence (scan file, log line or screenshot).>

### Q2. One address, how many machines?
<Your answer.>

### Q3. Inventory and defense
<Your answer.>

## 5. Personal Take Away
<In your own words, 120–250 words:>
- **The one thing** I will remember from this lab, and why it surprised or mattered to me.
- **A connection** to something I already knew (another class, a job, my own devices, the news).
- **A question I still have** that I'd like to explore.

## 6. Lab Feedback (5 points — guaranteed if completed honestly)

Your candid feedback makes this course better. These points are for completing the section, not for what you say, so be honest. Negative feedback is welcome.

### 6.1 Did anything in the lab not work as expected?
<Bugs, broken commands, environment problems, unclear instructions. Be specific and paste the error you saw.>

### 6.2 What was the hardest part — and was it the *intended* difficulty?

### 6.3 What was the most useful tool or concept you learned?

### 6.4 If you could change ONE thing about this lab, what would it be?

### 6.5 How many hours did you actually spend on this lab?

## 7. Critique the AI (10 points)
Everyone does this section, even if you used no AI for the rest of the lab.
1. Ask an AI assistant a question about this lab's main topic or tool (for example, how to do the task, or what defends against it). Paste your **prompt** and the **part of its answer you tested**.
2. Find **two mistakes or missing countermeasures** in the answer: wrong syntax, an invented flag, outdated advice, a missing defense, a claim that is not true.
3. **Prove at least one of them** with a command in your lab. Paste the command and its output as text. Your session log must show it.

| # | What the AI claimed | What is wrong or missing | How I proved it (command + output) |
|---|---|---|---|
| 1 | | | |
| 2 | | | |

## 8. AI-Use Note
<If you used AI: what you asked, what you verified in your lab, and what it got wrong. If you didn't use AI, write "I did not use AI for this lab." Honest notes are never penalized.>
