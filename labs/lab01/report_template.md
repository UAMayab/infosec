# Lab 01 — Operation GLASS HOUSE · Report

| | |
|---|---|
| **Student** | <full name> |
| **Student ID** | <ID> |
| **Team** | <team name: teams study together, but this report is individual> |
| **Date submitted** | <YYYY-MM-DD> |
| **Session logs** | `lab01-1.log` / `.timing`, … |

> **Integrity statement.** I did this lab in my own lab environment. Every token, command and answer in this report is my own work, and I can explain each of them live if asked.
> **Signature:** <type your full name>

---

## 1. Executive Summary
<3–5 sentences for a busy client: what you were asked to do, what you found, and the single most important thing they should fix or know.>

## 2. Tokens

| Token | Value | How I got it (one line) | Log file |
|---|---|---|---|
| T1 — WHOIS (domain) | `SACBE{...}` | | `lab01-1.log` |
| T2 — WHOIS (netblock) | | | |
| T3 — TXT verification | | | |
| T4 — DMARC | | | |

## 3. Walkthrough & Evidence

> **Privacy reminder:** never write a person's name, email or phone number from a real record. Write "a person's name" instead.

### 3.1 Part A — WHOIS of the practice target
```bash
whois anahuac.mx
```
| Field | Value |
|---|---|
| Registrar | |
| Created · Expires | |
| Registrant is a… (organization / person) | |
| Contact roles present (registrant, admin, tech, billing) and whether each is an organization or a person | |
| Name servers (host names) | |
| DNSSEC records present? | |

`whois merida.anahuac.mx` gave: <one sentence: what happened and why>

### 3.2 Part B — DNS as a map
| Question | Command | Answer |
|---|---|---|
| CNAME chain of `merida.anahuac.mx` and the kind of company that hosts it | `dig +noall +answer @1.1.1.1 merida.anahuac.mx` | |
| Name servers of `anahuac.mx` (provider) | | |
| MX of `anahuac.mx` (who handles email) | | |
| SPF: services authorized (`include:` names) and how it ends | | |
| DMARC policy | | |
| Other TXT records: which online services they hint at (no long values) | | |

### 3.3 Part C — More public sources
```bash
# crt.sh with curl + jq, subfinder, Wayback
```
| Source | What I found |
|---|---|
| crt.sh: number of certificates · distinct names · oldest and newest date | |
| subfinder (passive) | |
| Wayback: does a copy exist? closest date | |

![Netcraft site report for the campus site](images/01-netcraft.png)
![DNSdumpster result for the campus site](images/02-dnsdumpster.png)

| | Netcraft | DNSdumpster |
|---|---|---|
| Showed me something my commands did not | | |
| My commands showed something it did not | | |

### 3.4 Part D — Sacbé's public footprint
| Question | Command | Answer |
|---|---|---|
| T1: domain record (registrar · created · expires · contact roles · name servers; do they all resolve?) | `whois -h whois.sacbe.lab sacbe.lab` | |
| T2: netblock record (organization · address range) | | |
| T3: verification TXT, and the SPF record (who may send, how it ends) | | |
| T4: DMARC policy | | |
| MX and where the host points | | |
| `careers` and `status`: record type and what they reveal | | |
| Reverse DNS of 203.0.113.1 and 203.0.113.5; does each name resolve back? | `dig -x …` | |

## 4. Analysis Questions

### Q1. Two footprints
<Your answer. Explain *why*, compare, and point to your own evidence (section, log line or screenshot).>

### Q2. Email trust
<Your answer.>

### Q3. Sources compared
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
