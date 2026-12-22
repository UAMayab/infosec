# Lab 04 — Operation ROLL CALL · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab04-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for a busy client: what you were asked to do, what you found, and the single most important thing they should fix or know.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T1 — zone transfer | `SACBE{...}` | | `lab04-1.log` |
| T2 — SNMP program arguments | | | |
| T3 — open share | | | |
| T4 — account description | | | |
| T5 — mail server's answer | | | |
| ★ T6 — bonus (the share nobody listed) | | | |

## 3. Walkthrough & Evidence

**What changed since Lab 03** (new ports): <...>

### 3.1 Part A — DNS and NTP
```bash
dig AXFR sacbe.lab @203.0.113.1
```
**Hosts table**

| Name | Address | Public or private? | What the name suggests | Did I know it before? (lab) |
|---|---|---|---|---|
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |

| NTP question | Answer |
|---|---|
| Software and version | |
| Operating system and kernel release | |
| Stratum · time source | |

### 3.2 Part B — SNMP
```bash
# onesixtyone, snmpwalk
```
| SNMP question | Answer | What it gives an attacker |
|---|---|---|
| Description | | |
| Contact · location | | |
| IP addresses (one per network) | | |
| The program that shows too much: every fact in its arguments | | |

### 3.3 Part C — SMB
```bash
# nmblookup, smbclient, rpcclient, enum4linux-ng
```
![accounts found with a null session](images/01-accounts.png)

| Share | Comment | Opens without a password? | What I found |
|---|---|---|---|
| | | | |
| | | | |
| | | | |

**Accounts table**

| Account | Full name | Description | Flags (acb) | Confirmed by SMTP? |
|---|---|---|---|---|
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |
| | | | | |

| Policy | Value | Why it matters |
|---|---|---|
| Minimum length · complexity | | |
| Lockout | | |

Operating system according to `enum4linux-ng`: <...>

### 3.4 Part D — SMTP
```text
(your conversation with the mail server)
```
![my conversation with the mail server](images/02-smtp.png)

**What `smtp-user-enum` said about the account with different flags, and what the server really answered:**

### 3.5 ★ Bonus — The share nobody listed
**The chain (which service leaked what), and why neither leak looks serious by itself:**

## 4. Analysis Questions

### Q1. Roll call
<Your answer: map, people, weak points; then the one account and at least three facts from different services.>

### Q2. When tools are wrong
<Your answer: two cases. Explain *why* the tool was wrong and how you noticed.>

### Q3. Close it without breaking it
<Your answer: one change per service, then the order of urgency.>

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
