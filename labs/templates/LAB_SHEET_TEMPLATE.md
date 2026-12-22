# Lab XX — Operation <CODENAME>

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week <N> · Module <NN> <Name> |
| **Type** | Individual · take-home |
| **Estimated time** | <X–Y> hours, including the report |
| **Points** | 100 (+<B> bonus) · counts toward <Midterm I / Midterm II / Final> |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.
> *(Template note for the instructor: criteria A–D share 70 points. E–H are fixed at 10 + 5 + 5 + 10. **Lab 0 is exempt from row H** (Critique the AI): drop that row and give its 10 points to A–D.)*

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens** | <pts> | Every token valid, and the session log shows how you got it | Valid tokens earn their points | Missing, invalid, or not shown in the log |
| B | **Task evidence** | <pts> | <what complete looks like> | <what partial looks like> | <what zero looks like> |
| C | **Analysis questions** | <pts> | Answers explain *why*, compare, and cite your own evidence | Correct but descriptive only ("what", not "why") | Missing, wrong, or generic |
| D | **Evidence quality** | <pts> | Session log(s) cover all work; required screenshots present and readable; prompt shows your student ID | Something missing or unreadable | No log |
| E | **Personal Take Away** | 10 | Specific, connects to something you already knew, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one issue found, or claimed but not proved with evidence | Missing, or issues invented without evidence |
| | **Total** | **100** | | | |
| ★ | **Bonus** | +<B> | <bonus objective> | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted (see §7). No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

---

## 1. Mission Briefing

<Story: who you are (a Balam Security consultant), what Sacbé Logistics asked for, why it matters to them. Lead with the narrative; keep it to 1–3 short paragraphs.>

## 2. Rules of Engagement

<What is authorized for this engagement: scope, permitted and prohibited actions, and where the full ROE lives in your environment. Every lab restates this: you are authorized to test **only** your own lab environment.>

> 🎩 **Ethical hacking reminder.** <One or two lines that tie this lab's technique to the law and the professional code of conduct.>

## 3. Learning Objectives

By the end of this lab you will be able to:

| Bloom level | Objective |
|---|---|
| Remember | <recall/identify …> |
| Understand | <explain …> |
| Apply | <use tool X to …> |
| **Analyze** | <compare / distinguish / infer …: the target level for this course> |

## 4. Before You Start

1. Update your files and **deploy this lab on your host computer** (not inside Kali). The key is posted on Brightspace:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy labXX        # asks for this lab's key (hidden as you type)
   ./lab check
   ```
2. On the Kali desktop, open a terminal and **start recording** (see [How to record your terminal](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   mkdir -p ~/labXX/images && cd ~/labXX
   script --log-timing labXX-1.timing labXX-1.log
   ```
3. Copy the report template into your working folder and fill it in as you go:
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   cp ~/infosec/labs/labXX/report_template.md ~/labXX/report.md
   ```

## 5. Tasks

### Part A — <Title>

#### 📘 Background — <topic / tool>
<REQUIRED for every task. Teach before you ask. Explain the concept (what the service/protocol is, why it exists, its port), how the tool works (syntax, key options), and how to read its output (annotated example). Then a one-line "why attackers/defenders care". Assume a first-time cybersecurity student; don't give away the analysis answers.>

<Goal in one sentence. Steps. What to record in your report. Hints in a collapsible block:>

<details><summary>💡 Hint</summary>

<hint text>

</details>

### Part B — <Title>
...

### ★ Bonus — <Title>
<A problem-solving challenge: state the goal without giving the commands.>

## 6. Analysis Questions

<3–5 questions at Bloom's **Analyze** level: compare, explain why, infer from evidence, connect to the real world. Each answer must cite evidence from your own work.>

## 7. Submission

Submit **one zip file** on Brightspace, named `labXX_<studentID>.zip`, containing:

```
labXX_<studentID>/
├── report.md          ← your report (Markdown only)
├── images/            ← every screenshot used in the report
│   └── ...png
├── labXX-1.log        ← session log(s): one .log + .timing pair per recording
└── labXX-1.timing
```

```bash
cd ~ && cp -r labXX labXX_<studentID> && zip -r labXX_<studentID>.zip labXX_<studentID>
```

**Checklist before you upload**
- [ ] Every token in the report also appears in a session log
- [ ] Every image link works in the preview (see Appendix B)
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing labXX-1.timing labXX-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing labXX-2.timing labXX-2.log` |
| **Read** a log | `less -R labXX-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing labXX-1.timing labXX-1.log` |

**Tips**
- Start `script` **before** your first lab command, and only once. Don't start a recording inside another recording.
- Everything you type that appears on screen is recorded. Never type personal passwords while recording.
- Lost track of whether you're recording? Run `ps -o comm= $PPID`. If it prints `script`, you are.
- Open a new terminal tab? That tab is **not** recorded. Start a new numbered pair there.

## Appendix B — Writing your report in Markdown

Markdown is the **official format for all reports** in this course. It is plain text, so it works with `git`, it's searchable, and it's what professionals write documentation in.

| You want | You write |
|---|---|
| Heading | `## 3. Analysis` |
| Bold / italic | `**bold**` / `*italic*` |
| Inline command | `` `nmap -sV` `` |
| Command output | a fenced block: ```` ```text ```` … ```` ``` ```` |
| Image | `![Kali desktop with labctl check](images/01-labctl.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, Wireshark) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/labXX/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-labctl.png`, `02-website.png`, …
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/labXX && pandoc report.md -s --metadata title="Lab XX" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
