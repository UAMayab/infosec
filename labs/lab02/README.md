# Lab 02 — Operation PAPER TRAIL

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 1 · Module 02 Footprinting and Reconnaissance |
| **Type** | Individual · take-home |
| **Estimated time** | 3–4 hours, including the report |
| **Points** | 100 (+5 bonus) · counts toward Midterm I |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **Same craft, better tools.** In [Lab 01](../lab01/README.md) you read what registries and DNS publish. Now you let a framework do the legwork, and you learn that the files a company publishes (a PDF, a photo, a robots file) say more about it than its authors intended.

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T1–T5** | 25 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Task evidence** (the tables in Parts A–C) | 20 | Every table filled with correct values, each with the command that produced it; the 2 screenshots present | −1 per missing or wrong row | Tables missing |
| C | **Analysis questions** (3 × 5) | 15 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* you found | Missing, wrong, or generic |
| D | **Evidence quality** | 10 | Session log(s) cover all your work; the screenshots are readable; your prompt shows your student ID; `hosts.csv` included | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one mistake, or none proved | Missing |
| | **Total** | **100** | | | |
| ★ | **Bonus token T6** | +5 | Found, and you explain how you knew where to look | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

---

## 1. Mission Briefing

Sacbé Logistics has accepted the reconnaissance phase of the engagement. Their IT manager gave you an hour of her time and one sentence:

> *"We only publish what we want people to see. Prove me wrong."*

You will build a profile of Sacbé's public presence with three kinds of evidence: **host names** (what DNS reveals when you ask for many names), **the website** (the technology behind it and the pages it tries to hide), and **the documents** it publishes (the files that carry data nobody meant to share).

*(Sacbé Logistics and Balam Security are fictional organizations created for this course. The people on Sacbé's pages are fictional too.)*

## 2. Rules of Engagement

This lab happens **entirely inside your lab environment**. You are authorized to work against the Sacbé host that answers at `www.sacbe.lab` (public address `203.0.113.1`) and its DNS server `ns1.sacbe.lab`: every name you discover that points to that same address belongs to the same host and is in scope.

**Allowed:** DNS queries, HTTP requests with standard clients and with `whatweb` and `wafw00f` at their default level, and reading and downloading the files the website serves.
**Not allowed:** port scans and vulnerability scans (those start next week), login attempts, and anything aimed at a name or address that is **not** the host above. If you see a name pointing somewhere else (for example a private address), write it down as a finding and **do not touch it**.

> 🎩 **Ethical hacking reminder.** `whatweb` and `wafw00f` *send* requests to the target, so unlike Lab 01 this is **active** reconnaissance: it needs the written authorization you have in the ROE. Only the ROE makes it legal.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Name what `robots.txt`, `sitemap.xml`, `security.txt` and file metadata are for |
| Understand | Explain how a framework such as recon-ng stores and reuses what it finds |
| Apply | Use `recon-ng`, `dnsrecon`, `whatweb`, `curl` and `exiftool` to collect information about a target |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Compare discovery methods by what each finds and misses, and judge which findings matter most to an attacker and how to remove them |

## 4. Before You Start

1. Update your files and **deploy this lab on your host computer** (not inside Kali). The key is posted on Brightspace:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy lab02        # asks for the Lab 02 key (hidden as you type)
   ```
   Lab 02 needs Lab 01's deployment too (`./lab deploy lab01`), in case you skipped it.
2. In Kali, check that everything is green: `labctl check`
3. Open a terminal in Kali and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   mkdir -p ~/lab02/images ~/lab02/files && cd ~/lab02
   cp ~/infosec/labs/lab02/report_template.md report.md
   script --log-timing lab02-1.timing lab02-1.log
   ```

## 5. Tasks

### Part A — Finding hosts with a framework (Token T1)

#### 📘 Background — `recon-ng` and brute-forcing names
**recon-ng** is a reconnaissance *framework*: a console in which you load small **modules** (each does one job, such as "find hosts of a domain"), and everything they find goes into a **database** that every other module can read. That is its value: you chain steps, and nothing gets lost.

| Concept | What it is | Commands |
|---|---|---|
| **Workspace** | a separate project and database, one per engagement | `workspaces create sacbe` |
| **Marketplace** | the online list of modules; a module must be *installed* once | `marketplace search brute` · `marketplace install <module>` |
| **Module** | one job, named `<type>/<input>-<output>/<name>` | `modules load recon/domains-hosts/brute_hosts` |
| **Options** | module settings | `info` shows them · `options set SOURCE sacbe.lab` |
| **Run** | execute the loaded module | `run` |
| **Tables** | what was found | `show hosts` · `show domains` |

⚠️ Two options trip everybody:
- `SOURCE` is the module's input. It can be a single value (as here), a file, or `default` (read from the database).
- **`NAMESERVER` is a *global* option** (set it at the `[recon-ng][workspace] >` prompt, **before** loading a module, not inside one). It is the DNS server the modules ask, and its default is `8.8.8.8`, which knows nothing about `sacbe.lab`. Here you set it to Sacbé's DNS server, `203.0.113.1`.

**Brute-forcing names.** A **subdomain brute force** takes a *wordlist* (`www`, `mail`, `blog`, `vpn`…) and asks DNS for `<word>.sacbe.lab` for every word. Names that answer exist. It needs no special access, only a **wordlist**, so it finds only the names that are *in the list*. It is **noisy**: thousands of queries that the DNS server's logs record. That is why it is active reconnaissance, and why you are never allowed to run it against a domain that is not in your ROE.

Annotated example (a different, invented domain):
```text
[recon-ng][ejemplo][brute_hosts] > run
EJEMPLO.LAB
[*] No Wildcard DNS entry found.            ← checks first that EVERY name does not answer (a wildcard would hide the real ones)
[*] intranet.ejemplo.lab => (A) 10.0.0.5    ← found: <word>.<domain> => (record type) address
...
[*] 3 total (3 new) hosts found.             ← and they were saved in the hosts table
```

**Steps**
1. Start the framework and a workspace, and point it to Sacbé's DNS server:
   ```text
   recon-ng
   [recon-ng][default] > workspaces create sacbe
   [recon-ng][sacbe] > options set NAMESERVER 203.0.113.1
   ```
2. Install and load the modules you need (the first `marketplace install` downloads them; needs the internet):
   ```text
   [recon-ng][sacbe] > marketplace install recon/domains-hosts/brute_hosts
   [recon-ng][sacbe] > marketplace install recon/netblocks-hosts/reverse_resolve
   [recon-ng][sacbe] > marketplace install reporting/csv
   [recon-ng][sacbe] > modules load recon/domains-hosts/brute_hosts
   [recon-ng][sacbe][brute_hosts] > info                       # read the options: which wordlist file will it use?
   [recon-ng][sacbe][brute_hosts] > options set SOURCE sacbe.lab
   [recon-ng][sacbe][brute_hosts] > run                        # a long scroll of "No record found" is normal
   [recon-ng][sacbe][brute_hosts] > show hosts
   ```
3. Do the **reverse** direction: ask for the names of an entire address range (a *netblock*), then export the table:
   ```text
   [recon-ng][sacbe][brute_hosts] > modules load recon/netblocks-hosts/reverse_resolve
   [recon-ng][sacbe][reverse_resolve] > options set SOURCE 203.0.113.0/24
   [recon-ng][sacbe][reverse_resolve] > run
   [recon-ng][sacbe][reverse_resolve] > modules load reporting/csv
   [recon-ng][sacbe][csv] > options set FILENAME /home/vagrant/lab02/hosts.csv
   [recon-ng][sacbe][csv] > run
   [recon-ng][sacbe][csv] > exit
   ```
   📸 **Screenshot 1:** your terminal showing the `show hosts` table. Save it as `images/01-recon-ng.png`.
4. **Compare tools.** Run the classic brute forcer with another wordlist, and compare:
   ```bash
   dnsrecon -d sacbe.lab -n 203.0.113.1 -t brt -D /usr/share/dnsrecon/dnsrecon/data/namelist.txt
   ```
   (`-d` domain · `-n` name server to ask · `-t brt` brute-force mode · `-D` wordlist.) Then also read what the domain publishes with `dnsrecon -d sacbe.lab -n 203.0.113.1 -t std`.
5. After you leave recon-ng, count the words in that wordlist with `wc -l <file>`: how many DNS questions did step 2 send?
6. 🔑 **Token T1:** one of the hosts you found shows a website different from the main one. Visit it with `curl` and read **all** of its HTML.

**Fill a table** in your report: for every host name you know of at this point (the brute-force results *and* the names you already met in Lab 01: `mx1`, `careers`, `status`, `whois`…), mark whether recon-ng found it, whether dnsrecon found it, and how you know it exists.

### Part B — The website (Tokens T2, T3)

#### 📘 Background — What a website reveals
- **HTTP headers** (`curl -I <url>`: only the headers) show the server software and its version, in a header called `Server`. Old versions have known vulnerabilities, so a version is a gift.
- **`whatweb`** *fingerprints* a site: it compares the headers and pages with a database of technologies and prints what it believes the site runs. `-a 1` is the quietest level (a single request).
- **`wafw00f`** tests whether a **Web Application Firewall** (WAF) sits in front of a site. A WAF filters malicious requests, so knowing whether there is one tells you how noisy you can be.
- **`robots.txt`** is a file in the root of a site that asks search-engine crawlers **not** to visit certain paths (`Disallow: /private/`). It is a *request*, not security: anyone can read it, and it lists exactly the places the owner would rather not advertise.
- **`sitemap.xml`** lists the pages the owner **wants** indexed. Comparing it with `robots.txt` shows the difference between "published" and "hidden".
- **`/.well-known/security.txt`** is a standard (RFC 9116) where a site says how to report a vulnerability to them.
- **Page source**: a browser shows the rendered page, but the HTML underneath can include **comments** (`<!-- ... -->`) and tags (such as `<meta name="generator">`) that the page itself never displays. `curl <url>` shows the raw source.

**Tasks.** Record each command with its output:
1. `curl -I http://www.sacbe.lab`, `whatweb -a 1 http://www.sacbe.lab`, `wafw00f http://www.sacbe.lab`. Report: web server and version, operating system, whether a WAF exists, and any unusual header.
2. Read `robots.txt`, `sitemap.xml` and `.well-known/security.txt` (for example `curl http://www.sacbe.lab/robots.txt`). Report which path appears in `robots.txt` but **not** in the sitemap.
3. 🔑 **Token T3:** visit that path.
4. 🔑 **Token T2:** read the **source** of the careers page (`curl http://www.sacbe.lab/careers.html`) from top to bottom. Besides the token, list **every technology** the vacancy mentions.
5. Read the team page (`curl http://www.sacbe.lab/team.html`). Report the **email naming convention** (the pattern, not the people) and the roles listed. Everyone on this page is fictional, so you may write their roles, but write only the pattern of the addresses.

### Part C — The files the company published (Tokens T4, T5, ★T6)

#### 📘 Background — Metadata
**Metadata** is "data about data": information that software writes *inside* a file without telling you. A photo from a phone carries the **camera model, the time, and often the GPS position** where it was taken (these are **EXIF** tags). An office document or PDF carries the **author's account name, the program and version that made it, and sometimes the path of the original file** on the author's computer. Companies publish files without cleaning this, so attackers read it to learn **user names** (to guess logins), **software versions** (to pick exploits) and **locations**.

**`exiftool`** reads (and writes) metadata of almost any file type:
```bash
exiftool file.pdf                  # all the tags
exiftool -G1 -s file.jpg           # -G1 shows which group each tag lives in, -s shows short tag names
exiftool -n -GPSLatitude -GPSLongitude file.jpg   # only these tags; -n prints plain numbers (decimal degrees)
```
Annotated example (invented file):
```text
Author       : jperez                               ← an account name: a candidate user name
Creator      : Microsoft Word 2019                  ← software and version
Title        : C:\Users\jperez\Desktop\plan.docx    ← the path where the author saved the original
GPS Position : 20 deg 58' 0.00" N, 89 deg 37' 0.00" W   ← where the picture was taken (degrees, minutes, seconds)
```
Coordinates are shown as *degrees, minutes, seconds*; **N/S** is latitude and **E/W** longitude. West and South are negative when written as decimal numbers.

**Tasks.** The site publishes a brochure, an annual report and a photo. Find their addresses in the sitemap and in the source of the "Acerca de" page, download them into `~/lab02/files` and read their metadata:
```bash
cd ~/lab02/files
wget http://www.sacbe.lab/docs/brochure-2026.pdf     # then the other PDF, and the photo
exiftool brochure-2026.pdf
```
1. 🔑 **Token T4** is in the metadata of one of the PDFs.
2. 🔑 **Token T5** is in the metadata of the photo. Report also: the device, the date taken, the GPS position **converted to decimal degrees**, and what the position suggests. (You may look up the position on a map.)
3. For each file, **fill a table** of every leaked fact (a user name, the program, the original path, the device and so on), with the tag it came from.
4. 📸 **Screenshot 2:** your terminal showing `exiftool` on the photo with the GPS tags visible. Save it as `images/02-exif.png`.

#### ★ Bonus — The document nobody linked (Token T6, +5)
The annual report's metadata contains a hint about another document. Nobody links to it, and the server does not list folders. Use the hint, fetch the file, and read **its** metadata. Explain in your report how you knew where to look.

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a section, a log line or a screenshot).

1. **Building a profile.** From everything you collected in Parts A–C, list at least **eight facts** about Sacbé's IT (people, technology, naming, locations), each with its source. Then choose the **three** that would help an attacker most in the next phase, and explain *why* each one helps.
2. **Methods compared.** Compare what recon-ng, dnsrecon and simply *reading the records* (Lab 01) found. Which names did each method miss, and **why**? What does that tell you about relying on a single technique or a single wordlist?
3. **Closing the leaks.** Choose **three** findings from this lab. For each, propose a concrete fix, and judge honestly whether the fix would stop a determined attacker or only slow them down. Include what `robots.txt` can and cannot protect.

## 7. Submission

Fill in `~/lab02/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab02_<studentID>/
├── report.md
├── hosts.csv          ← the recon-ng export
├── images/
│   ├── 01-recon-ng.png
│   └── 02-exif.png
├── files/             ← the downloaded brochure, report and photo
├── lab02-1.log        ← plus lab02-2.log/.timing, etc. if you recorded more than once
└── lab02-1.timing
```

```bash
cd ~ && cp -r lab02 lab02_<studentID> && zip -r lab02_<studentID>.zip lab02_<studentID>
```
Upload `lab02_<studentID>.zip` to the **Lab 02** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T1–T5 (and T6 if found) are in the report, and each one appears in a session log
- [ ] The tables of Parts A–C are complete
- [ ] The 2 screenshots display in the preview (Appendix B), and `hosts.csv` is in the zip
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab02-1.timing lab02-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab02-2.timing lab02-2.log` |
| **Read** a log | `less -R lab02-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab02-1.timing lab02-1.log` |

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
| Image | `![recon-ng showing the hosts table](images/01-recon-ng.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, Wireshark) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab02/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-recon-ng.png`, `02-exif.png`.
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab02 && pandoc report.md -s --metadata title="Lab 02" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
