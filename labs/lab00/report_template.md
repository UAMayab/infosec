# Lab 00 — Operation FIRST LIGHT · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab00-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for Sacbé Logistics: what you were asked to do, what you were able to reach, and the most important thing you noticed.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T0 — ROE | `SACBE{...}` | | `lab00-1.log` |
| T1 — HTTP | | | |
| T2 — FTP | | | |
| T3 — DNS | | | |
| T4 — SSH banner | | | |
| T5 — Hidden file | | | |
| ★ T6 — Help desk (bonus) | | | |

## 3. Walkthrough & Evidence

### 3.1 Environment ready
![labctl check all green, prompt showing my student ID](images/01-labctl.png)

### 3.2 Part A — Rules of Engagement
**What I did:**

```bash

```

### 3.3 Part B — The company website
**What I did:**

```bash

```
```text
<the response headers, trimmed>
```
![Sacbé Logistics website in Firefox](images/02-website.png)

**What it means:**

### 3.4 Part C — The public file server
**What I did:**

```bash

```
**What it means:**

### 3.5 Part D — The company DNS
**What I did:**

```bash

```
```text
<the ANSWER SECTION and the SERVER: line>
```
**What it means:**

### 3.6 Part E — SSH login and hidden file
![SSH login showing the banner](images/03-ssh-banner.png)

```bash

```
**What it means:**

### 3.7 Server Profile

| # | Question | Command | Answer |
|---|---|---|---|
| 1 | Hostname | `hostname` | |
| 2 | OS and version | `cat /etc/os-release` | |
| 3 | Kernel version | `uname -r` | |
| 4 | CPU architecture · cores | `uname -m` · `nproc` | |
| 5 | Memory total · available | `free -h` | |
| 6 | Root disk size · used | `df -h /` | |
| 7 | Uptime | `uptime -p` | |
| 8 | My user and groups | `id` | |
| 9 | Accounts with a login shell | `grep -E 'sh$' /etc/passwd` | |
| 10 | Network interfaces and IPs | `ip -br addr` | |
| 11 | Listening TCP ports | `ss -tln` | |
| 12 | Can my user run commands as root? | `sudo -l` | |

### 3.8 ★ Bonus — The help desk
**How I found it:**

```bash

```

## 4. Analysis Questions

### Q1. Cleartext vs. encrypted
<Your answer, with evidence.>

### Q2. Information leaks
<Your answer, with evidence.>

### Q3. Reading the network from one host
<Your answer, with evidence.>

### Q4. The ROE in the real world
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

## 7. AI-Use Note
<If you used AI: what you asked, what you verified in your lab, and what it got wrong. If you didn't use AI, write "I did not use AI for this lab." Honest notes are never penalized.>
