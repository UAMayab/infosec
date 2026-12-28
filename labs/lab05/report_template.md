# Lab 05 — Operation STRESS TEST · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab05-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for a busy client: what you were asked to do, what you found, and the single most important thing they should fix or know.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T1 — file in an open folder | `SACBE{...}` | | `lab05-1.log` |
| T2 — nuclei result | | | |
| T3 — proof of the serious CVE | | | |
| T4 — patch record (login as `intern`) | | | |
| T5 — my own template | | | |
| ★ T6 — bonus (two findings together) | | | |

## 3. Walkthrough & Evidence

### 3.1 Part A — Hundreds of criticals
```bash
# nmap --script vulners, dpkg -l, zgrep
```
| Question | Answer |
|---|---|
| Different CVEs listed by `vulners` for *www* | |
| With a score of 9 or more | |
| Installed revision of `openssh-server` · `apache2` | |
| CVEs mentioned in the changelogs · not mentioned | |

### 3.2 Findings table
Verdict: **True positive**, **False positive** or **Not confirmed**.

| # | Target | Finding | Tool | Verdict | Proof (command and what it showed) |
|---|---|---|---|---|---|
| 1 | www | CVE-… (OpenSSH) | vulners | | |
| 2 | www | CVE-… (OpenSSH) | vulners | | |
| 3 | www | CVE-… (Apache) | vulners | | |
| 4 | www | CVE-… (Apache) | vulners | | |
| 5 | rutas | | nikto | | |
| 6 | rutas | | nikto | | |
| 7 | rutas | | nikto | | |
| 8 | rutas | | nikto | | |
| 9 | rutas | | nuclei | | |
| 10 | rutas | | nuclei | | |
| 11 | rutas | | my template | | |

(Add the rows you need.)

### 3.3 Part C — Proof by hand
![proof of the file read](images/01-proof.png)

**The template of the serious CVE:** request, matcher, CVSS, EPSS: <...>

**The same CVE in `vulners` and in `nuclei`:** <the two scores, and why they differ>

**Compare the tools**

| Finding | vulners | nikto | nuclei |
|---|---|---|---|
| | ✔ / ✘ | ✔ / ✘ | ✔ / ✘ |
| | | | |
| | | | |

### 3.4 Part D — Risk table
![one of my CVSS calculations](images/02-cvss.png)

| Order | Finding | My CVSS vector | Score | Exposed? | Public exploit? | What the company would lose | Repair |
|---|---|---|---|---|---|---|---|
| 1 | | | | | | | |
| 2 | | | | | | | |
| 3 | | | | | | | |
| 4 | | | | | | | |

**The values I doubted, and why I chose them:** <...>

### 3.5 Part E — My detector
```yaml
(your template)
```
**Why it does not report the other two servers:** <...>

### 3.6 ★ Bonus — Two small findings, one big one
**The chain, and why it is worse together:**

## 4. Analysis Questions

### Q1. The insurance report
<Your paragraph for the client, then your numbers. What does "not mentioned" mean?>

### Q2. Three tools, three opinions
<Your answer.>

### Q3. Monday morning
<Your three repairs in order, the one you left out, and your decision about the opening.>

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
