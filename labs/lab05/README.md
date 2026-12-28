# Lab 05 — Operation STRESS TEST

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 3 · Module 05 Vulnerability Analysis |
| **Type** | Individual · take-home |
| **Estimated time** | 4–5 hours, including the report |
| **Points** | 100 (+5 bonus) · counts toward Midterm I |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **A scanner gives you a list. A professional gives you an answer.** In [Lab 03](../lab03/README.md) and [Lab 04](../lab04/README.md) you learned what exists. Now you decide what is *weak*, what is only *noise*, and what must be fixed on Monday.

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T1–T5** | 25 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Task evidence** (Parts A–E) | 20 | Findings table with a proved verdict in every row, and risk table in a justified order, with the commands that produced them; the 2 screenshots present | −1 per missing or wrong row | Tables missing |
| C | **Analysis questions** (3 × 5) | 15 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* you found | Missing, wrong, or generic |
| D | **Evidence quality** | 10 | Session log(s) cover all your work; the screenshots are readable; your prompt shows your student ID; `sacbetrack.yaml` and `scans/` included | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one mistake, or none proved | Missing |
| | **Total** | **100** | | | |
| ★ | **Bonus token T6** | +5 | Found, and you explain why the two findings are worse together | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

---

## 1. Mission Briefing

Sacbé Logistics is about to open a new website, **Rutas** (`rutas.sacbe.lab`), where customers will follow their deliveries. It goes live on Monday.

At the same time, an insurance company ran an automatic scanner against the main server and sent the IT manager a report with **hundreds of "critical" vulnerabilities**. The systems administrator is offended: he says that he installs every update.

> *"I have two problems,"* writes Ana Canul. *"I don't know if the main server is really in danger, and I don't know if Rutas is ready. I have one weekend and one administrator. Tell me what is TRUE and what we fix FIRST."*

*(Sacbé Logistics and Balam Security are fictional organizations created for this course.)*

## 2. Rules of Engagement

This lab happens **entirely inside your lab environment**.

| | |
|---|---|
| **In scope** | `203.0.113.1` (the main server, *www*): ports 22 and 80 · `10.10.10.22` (*rutas*): port 80 · `10.10.10.20` (*portal*): port 80, only in Part E |
| **Out of scope** | Every other address, and the real Internet |
| **Allowed** | Vulnerability scanners (`nmap` with the script `vulners`, `nikto`, `nuclei`), opening pages and files that need no password, and one login on *www* with the account `intern`, whose password is in the Rules of Engagement of Lab 0 |
| **Allowed proof** | To prove that a file can be read, read **`/etc/passwd`** and nothing else. (The bonus authorizes one more file.) |
| **Not allowed** | Running exploit programs, trying to execute commands on a target, using any password or key that you find, changing anything, and denial-of-service tests |

> 🎩 **Ethical hacking reminder.** The difference between a vulnerability assessment and an attack is *where you stop*. You prove that the door opens, you write it down, and you don't walk in. Vulnerability scanners are also noisy: they send thousands of strange requests and can break fragile systems, so nobody runs them without written permission.

**What leaves your computer.** Two tools in this lab talk to the Internet. The script `vulners` sends the *names and versions* of the software it found to the site vulners.com. `nuclei` can use an outside server to detect some vulnerabilities, and we turn that off with `-ni`. In a real project, you must ask the client whether this is acceptable.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Name the parts of a CVE identifier and of a CVSS score |
| Understand | Explain how a scanner decides that something is vulnerable, and why it can be wrong |
| Apply | Use `nmap` + `vulners`, `nikto`, `nuclei`, `searchsploit` and `cvss_calculator`, and write your own `nuclei` template |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Separate true findings from false positives with evidence, and order the true ones by real risk |

## 4. Before You Start

1. Update your files and **deploy this lab on your host computer** (not inside Kali). The key is posted on Brightspace. **Your computer needs Internet for this step**, because Kali downloads about 90 MB of scanner templates:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy lab05        # asks for the Lab 05 key (hidden as you type)
   ```
   Lab 05 builds on the deployments of Labs 00, 01 and 03.
2. In Kali, check that everything is green: `labctl check`
3. Open a terminal in Kali and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   mkdir -p ~/lab05/images ~/lab05/scans && cd ~/lab05
   cp ~/infosec/labs/lab05/report_template.md report.md
   script --log-timing lab05-1.timing lab05-1.log
   ```

**The rule of this lab: a scanner's finding is a question, not an answer.** For each one, you will write one of these words in your report:

| Verdict | Meaning |
|---|---|
| **True positive** | the tool reports it, and you proved it |
| **False positive** | the tool reports it, and you proved that it is not so |
| **Not confirmed** | you could not prove it either way. Say what is missing. |

(A *false negative* is the fourth case: a real problem that the tool did **not** report. It is the most dangerous one, because nobody warns you.)

## 5. Tasks

### Part A — Hundreds of criticals (Token T4)

#### 📘 Background — CVE, CVSS and version matching
A **vulnerability** is a weakness that somebody could use to do something they should not. Each publicly known one gets a number, the **CVE** (Common Vulnerabilities and Exposures): `CVE-2014-0160` is number 160 of the year 2014. (That one is the famous *Heartbleed*.)

**CVSS** (Common Vulnerability Scoring System) gives it a severity from 0 to 10:

| Score | 0.1–3.9 | 4.0–6.9 | 7.0–8.9 | 9.0–10 |
|---|---|---|---|---|
| **Name** | Low | Medium | High | Critical |

The simplest way to find vulnerabilities is **version matching**: read the version of a program, and look it up in a list. The `nmap` script **`vulners`** does that: it takes what `-sV` found and asks the site vulners.com.
```bash
nmap -n -Pn -p <ports> -sV --script vulners <address>
```
Annotated example (invented address):
```text
21/tcp open  ftp  vsftpd 2.3.4                     ← what -sV read
| vulners:
|   cpe:/a:vsftpd:vsftpd:2.3.4:                    ← the product and version it asked about
|     CVE-2011-2523   9.8   https://vulners.com/…  ← CVE, CVSS score, link
|_    EDB-ID:49757    9.8   https://vulners.com/…  *EXPLOIT*   ← a public exploit exists
```
Notice what did **not** happen: nobody tested anything. The script never touched the weakness. It only read a number.

#### 📘 Background — Why the version number can lie
Linux distributions such as Ubuntu promise that a release doesn't change under your feet. So, when a hole is found in a program, they usually **don't** install the new version. They take only the repair and add it to the old one. This is called **backporting**:

```text
openssh  9.6p1 - 3ubuntu13.20
         └─┬─┘   └────┬────┘
   version of the     Ubuntu's own revision: this is
   original program   the part that grows with each repair
```
A scanner outside the machine sees `9.6p1` and thinks "old". The truth is inside, in the **changelog**, the diary of every package:

| Command (on the server) | What it tells you |
|---|---|
| `dpkg -l <package>` | the installed version, **with** the revision |
| `zcat /usr/share/doc/<package>/changelog.Debian.gz \| less` | every change, newest first, with the CVE numbers it repairs |
| `zgrep <CVE> /usr/share/doc/<package>/changelog.Debian.gz` | whether that CVE is mentioned. No output = not mentioned |

Checking from the inside, with a login, is called an **authenticated scan**. It is slower to arrange and far more exact, so professionals ask the client for a limited account. Yours is `intern`.

**Tasks**
1. Scan ports 22 and 80 of `203.0.113.1` with `vulners`, and save the result: add `-oN scans/www-vulners.txt`. (No results? vulners.com may be blocked on your network. Use the saved copy in `/usr/share/lab05/vulners-saved.txt` and say so in your report.)
2. How many different CVEs does it list, and how many have a score of 9 or more? To count without repeating: `grep -oE "CVE-[0-9]+-[0-9]+" scans/www-vulners.txt | sort -u | wc -l`
3. Log in to the server (`ssh intern@203.0.113.1`) and find the installed revision of `apache2` and `openssh-server`.
4. Choose **four** CVEs from the list: two of OpenSSH and two of Apache, with high scores. For each one, look in the changelog of the right package and write your verdict in the **findings table** of your report.
5. 🔑 **Token T4:** the administrator keeps a record of his updates in `/srv/sacbe/it/`. Does it support his story?
6. **Go further than four.** Copy your list of CVEs and check them all with a loop. How many are mentioned in the changelogs, and how many are not? *Be careful:* what can it mean that a CVE is **not** mentioned? Think of at least two explanations and keep them for question 1.
   ```bash
   # in Kali:       grep -oE "CVE-[0-9]+-[0-9]+" scans/www-vulners.txt | sort -u > scans/cves.txt
   #                scp scans/cves.txt intern@203.0.113.1:/tmp/
   # on the server:
   for c in $(cat /tmp/cves.txt); do
     zgrep -q $c /usr/share/doc/apache2/changelog.Debian.gz /usr/share/doc/openssh-server/changelog.Debian.gz && echo "$c mentioned" || echo "$c NOT mentioned"
   done | sort -k2 | tee /tmp/result.txt | cut -d' ' -f2- | sort | uniq -c
   ```

### Part B — Is Rutas ready? First pass with nikto (Token T1)

#### 📘 Background — nikto
**`nikto`** is a web server scanner. It asks for thousands of addresses that are *often* left behind by mistake (backups, test pages, configuration files) and looks at the answers and the headers. It doesn't hide: it is one of the loudest tools that exist.
```bash
nikto -h http://<address> -ask no | tee scans/nikto.txt      # -h = the host   -ask no = don't offer to send data to the authors
```
Annotated example (invented site):
```text
+ Server: Apache/2.2.8 (Ubuntu)                                ← what the server says about itself
+ [013587] /: Suggested security header missing: …             ← advice, not a hole
+ [600050] Apache/2.2.8 appears to be outdated                 ← version matching again
+ [750500] /old/: Directory indexing found.                    ← the server lists the files of a folder
```
Two ideas you need to read its results:
- **Status codes.** A web server answers each request with a number: `200` = here it is, `301`/`302` = it moved, `403` = forbidden, `404` = doesn't exist. nikto trusts these numbers. Some sites answer `200` to *everything* and show a friendly message, so tools believe that pages exist when they don't.
- **Directory indexing.** If a folder has no home page, some servers show the list of its files. Everything in it is then public.

**Tasks**
1. Run nikto against `http://10.10.10.22`. It sends more than 8,000 requests and usually finishes in less than a minute here (on a real site it can take much longer).
2. Copy each *different* finding to your findings table. (You can group the "header missing" lines into one.)
3. **Check every finding by hand** with `curl -i http://10.10.10.22/<path>` and write your verdict. At least one of them is a false positive: prove it by asking for a page that you invent, and compare the two answers.
4. 🔑 **Token T1** is in a file that anybody can download. What else does that file reveal, and what would happen if the data were real?

### Part C — Ask better questions with nuclei (Tokens T2, T3)

#### 📘 Background — nuclei and its templates
**`nuclei`** works in the opposite way to a version match. It has thousands of small recipes called **templates**. Each one describes a *request* to send and *what the answer must look like* if the problem is real. So a finding from nuclei usually means that the weakness **answered**, and not only that a number looked old.

| Option | What it does |
|---|---|
| `-u <address>` · `-l <file>` | one target · a list of targets |
| `-tags a,b,c` | use only the templates about these subjects |
| `-t <file>` | use only this template |
| `-ni` | don't use the outside detection server |
| `-duc` | don't look for updates now |
| `-o <file>` | save the results |

Annotated example (invented):
```text
[phpinfo-files] [http] [low] http://192.0.2.7/info.php ["7.2.24"]
 └ template       └ how  └ severity  └ exact address       └ data that it extracted
```

#### 📘 Background — Path traversal
A web server should only give out files from its own folder. In a path, `..` means "the folder above". If a program doesn't check it, a request such as `/images/../../../etc/hostname` *climbs out* of the web folder and reads any file on the machine. This is called **path traversal**. Servers block `..`, so attackers hide it in **URL encoding**, where any character can be written as `%` plus its number: a dot is `%2e`.

On Linux, the classic proof is `/etc/passwd`. It lists the accounts of the system, every user may read it, and, despite its name, it hasn't contained passwords for decades. It proves the hole without stealing a secret.

`curl` normally tidies up the `..` before sending. With **`--path-as-is`** it sends exactly what you wrote.

**Tasks**
1. Run nuclei with the subjects that fit what you already know about this server:
   ```bash
   nuclei -u http://10.10.10.22 -ni -duc -tags apache,git,listing -o scans/nuclei.txt
   ```
2. 🔑 **Token T2** is in one of the results. Open that address with `curl`. A `.git` folder is the memory of a project's source code: explain what this file reveals and why it must never be on a public server. (**Don't use** what you find in it: see the Rules of Engagement.)
3. Read the template that found the most serious problem. Its name is the CVE number:
   ```bash
   less ~/.local/nuclei-templates/http/cves/2021/<name>.yaml
   ```
   Find the *request*, the *matchers* (the condition that decides), the CVSS score, and the field `epss-score` (the probability that somebody attacks this vulnerability in the next 30 days, from 0 to 1).
4. 🔑 **Token T3:** repeat the proof **by hand**. Take the address that nuclei printed, and ask for it with `curl -s --path-as-is '<address>'`. Read the answer completely.
   📸 **Screenshot 1:** the command and its answer. Save it as `images/01-proof.png`.
5. Now scan port 80 of *rutas* with `vulners` too (`-oN scans/rutas-vulners.txt`) and find the **same CVE** in its results. Compare its score with the one in nuclei's template. They are not equal: keep both for Part D.
6. **Compare the three tools.** Which findings did only one tool report? Which tool missed something important?

### Part D — From findings to risk

#### 📘 Background — How a CVSS score is built
A CVSS score is not an opinion. It is calculated from eight answers, written as a **vector**:

| Metric | Question | Values |
|---|---|---|
| **AV** Attack Vector | From where? | **N**etwork · **A**djacent network · **L**ocal · **P**hysical |
| **AC** Attack Complexity | Does it need luck or special conditions? | **L**ow · **H**igh |
| **PR** Privileges Required | Must the attacker have an account? | **N**one · **L**ow · **H**igh |
| **UI** User Interaction | Must a victim do something? | **N**one · **R**equired |
| **S** Scope | Does the damage go beyond the vulnerable part? | **U**nchanged · **C**hanged |
| **C / I / A** | How much is lost of Confidentiality, Integrity and Availability? | **N**one · **L**ow · **H**igh |

```bash
cvss_calculator -v CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H      # 7.8: a user of the machine becomes administrator
cvss_calculator                                                       # without a vector, it asks you question by question
```

**Severity is not risk.** The score describes the hole. It knows nothing about *your* company. To decide what to fix first, add three questions:

| Question | Where you find the answer |
|---|---|
| Is it **exposed** (can strangers reach it)? | your own scans |
| Is there a **public exploit**, or is it being used? | `searchsploit`, the EPSS score, and the *KEV* list (vulnerabilities known to be used by real attackers. In nuclei's templates, look for the word `kev` in the tags) |
| What is **behind** it, and what would the company lose? | the client's business |

**`searchsploit`** searches an offline copy of the Exploit Database, a public library of exploits: `searchsploit apache 2.2.8` lists titles, and `searchsploit -x <number>` shows one so that you can **read** it.

**Tasks**
1. Search for exploits of the serious CVE of *rutas*, and read the program that you find (**don't run it**). What does it do beyond reading files? This explains why two sources can score the same CVE differently.
2. Calculate the CVSS score of **four true findings** of *rutas* yourself. Choose each value, write the vector in your report, and justify the ones that you doubted.
   📸 **Screenshot 2:** one of your calculations. Save it as `images/02-cvss.png`.
3. **Fill the risk table** and order it from "fix first" to "can wait".

### Part E — Write your own detector (Token T5)

#### 📘 Background — Anatomy of a template
Public scanners only know public problems. When a vendor announces a hole in the program that *your* client uses, you can be ready before the tools are. A nuclei template is a text file in **YAML**, a format where the **indentation (spaces, never tabs) carries the meaning**.

This one looks for an invented printer page that shows its model without a login:
```yaml
id: printer-status-open          # a short name, without spaces

info:
  name: Printer - status page without login
  author: your-name
  severity: low

http:
  - method: GET
    path:
      - "{{BaseURL}}/printer/status?lang=en"     # {{BaseURL}} is replaced with each target

    matchers-condition: and      # ALL the matchers must be true
    matchers:
      - type: status
        status:
          - 200
      - type: word
        words:
          - "PrinterOS"

    extractors:                  # what to print when it matches
      - type: regex
        group: 1                 # the part inside the parentheses
        regex:
          - 'model": "([^"]+)'
```
Why two matchers? A status of 200 alone is not proof (remember Part B). A good detector asks for something that **only** a vulnerable system would say.

**Tasks**
1. Read the vendor's advisory: `cat /usr/share/lab05/advisory.txt`. Which address, which parameter, and which data?
2. Look at the normal answer and at the vulnerable answer with `curl`. What is **only** in the second one?
3. Write your template in `~/lab05/sacbetrack.yaml` with a text editor (`nano sacbetrack.yaml`), and check its grammar: `nuclei -t sacbetrack.yaml -validate -duc`
4. 🔑 **Token T5:** make your extractor print the *build identifier*. Then run your template against the **three** web servers at once. It must report one, and stay silent about the others:
   ```bash
   printf 'http://203.0.113.1\nhttp://10.10.10.20\nhttp://10.10.10.22\n' > targets.txt
   nuclei -l targets.txt -t sacbetrack.yaml -ni -duc
   ```

#### ★ Bonus — Two small findings, one big one (Token T6, +5)
A file you saw in Part B gives you the exact path of another file, which is **not** in the web folder. A finding from Part C lets you read it. For this bonus, you are authorized to read **that one file**.

Read it, and explain in your report how two findings that looked separate become more serious **together**.

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a scan file, a log line or a screenshot).

1. **The insurance report.** Is the main server in danger? Write the answer for Ana Canul in one paragraph, and then defend it with your numbers from Part A. What does it mean that a CVE is *not* mentioned in the changelog? What would you do next with those cases?
2. **Three tools, three opinions.** Compare how `vulners`, `nikto` and `nuclei` decide that something is vulnerable. Give one true finding, one false positive and one thing missed, each with its **reason**. If you could run only one of them on Rutas, which one, and what risk would you accept?
3. **Monday morning.** The administrator has time for **three** repairs before Rutas opens. Which three, in which order, and why? Name one finding with a high score (or a scary name) that you decided **not** to put on the list, and defend that decision. Should Rutas open on Monday?

## 7. Submission

Fill in `~/lab05/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab05_<studentID>/
├── report.md
├── sacbetrack.yaml    ← your template
├── images/
│   ├── 01-proof.png
│   └── 02-cvss.png
├── scans/             ← the results of vulners, nikto and nuclei
├── lab05-1.log        ← plus lab05-2.log/.timing, etc. if you recorded more than once
└── lab05-1.timing
```

```bash
cd ~ && cp -r lab05 lab05_<studentID> && zip -r lab05_<studentID>.zip lab05_<studentID>
```
Upload `lab05_<studentID>.zip` to the **Lab 05** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T1–T5 (and T6 if found) are in the report, and each one appears in a session log
- [ ] Every row of the findings table has a verdict **and** its proof
- [ ] The risk table is in order, with your own CVSS vectors
- [ ] The 2 screenshots display in the preview (Appendix B); `sacbetrack.yaml` and `scans/` are in the zip
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab05-1.timing lab05-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab05-2.timing lab05-2.log` |
| **Read** a log | `less -R lab05-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab05-1.timing lab05-1.log` |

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
| Image | `![proof of the file read](images/01-proof.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, a second terminal) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab05/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-proof.png`, `02-cvss.png`.
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab05 && pandoc report.md -s --metadata title="Lab 05" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
