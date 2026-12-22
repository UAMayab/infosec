# Lab 02 — Operation PAPER TRAIL · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab02-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for a busy client: what you were asked to do, what you found, and the single most important thing they should fix or know.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T1 — hidden host | `SACBE{...}` | | `lab02-1.log` |
| T2 — careers page source | | | |
| T3 — path in robots.txt | | | |
| T4 — PDF metadata | | | |
| T5 — photo metadata | | | |
| ★ T6 — bonus (unlinked document) | | | |

## 3. Walkthrough & Evidence

### 3.1 Part A — Finding hosts with a framework
```bash
# recon-ng session (brute_hosts, reverse_resolve, csv export), dnsrecon
```
![recon-ng hosts table](images/01-recon-ng.png)

Words in the wordlist (= DNS questions sent): <number>

| Host name | In recon-ng? | In dnsrecon? | How I know it exists |
|---|---|---|---|
| | | | |
| | | | |
| | | | |
| | | | |
| | | | |
| | | | |
| | | | |
| | | | |

### 3.2 Part B — The website
```bash
curl -I http://www.sacbe.lab
whatweb -a 1 http://www.sacbe.lab
wafw00f http://www.sacbe.lab
```
| Question | Answer |
|---|---|
| Web server and version · operating system | |
| Is there a WAF? | |
| Unusual header | |
| Path in robots.txt but not in the sitemap | |
| Technologies mentioned in the careers page | |
| Email naming convention (pattern only) · roles on the team page | |

### 3.3 Part C — Metadata
```bash
exiftool ...
```
![exiftool on the photo with the GPS tags](images/02-exif.png)

| File | Tag | Value | What it reveals |
|---|---|---|---|
| brochure-2026.pdf | | | |
| annual-report-2025.pdf | | | |
| warehouse.jpg | | | |

GPS position in decimal degrees: <lat, lon> — what it suggests: <...>

### 3.4 ★ Bonus — The document nobody linked
**How I knew where to look:**

## 4. Analysis Questions

### Q1. Building a profile
<Your answer: at least eight facts with their sources, then your top three and why.>

### Q2. Methods compared
<Your answer. Explain *why*, compare, and point to your own evidence (section, log line or screenshot).>

### Q3. Closing the leaks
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
