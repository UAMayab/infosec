# Lab 00 — Operation FIRST LIGHT

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 1 · Module 01 Introduction to Ethical Hacking |
| **Type** | Individual · take-home |
| **Estimated time** | 2–3 hours, including the report |
| **Points** | 100 (+5 bonus) · counts toward Midterm I |
| **Due** | **Sunday, January 17, 2027, 23:59** (Mérida time). No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **Super beginner friendly.** Every token is a single command away, and the commands are given to you. The goal is to get comfortable with your environment, the terminal, and the way every lab in this course is run and graded.

---

## 0. Grading Rubric

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T0–T5** | 30 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Server profile** (Part E table) | 20 | All 12 rows answered correctly, with the command shown | −2 per missing or wrong row | Table missing |
| C | **Analysis questions** (4 × 5) | 20 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* happened | Missing, wrong, or generic |
| D | **Evidence** | 10 | Session log(s) cover all your work; the 3 required screenshots are present and readable; your prompt shows your student ID | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| | **Total** | **100** | | | |
| ★ | **Bonus token T6** | +5 | Found and explained how | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

> 📝 **Heads-up:** there will be a **Brightspace quiz on the Rules of Engagement** (Part A). Read the whole document, not only the token at the bottom.

---

## 1. Mission Briefing

Welcome to **Balam Security**. It's your first week as a junior security consultant.

Our newest client is **Sacbé Logistics**, a Mérida-based company that moves freight across the Yucatán Peninsula: warehouses, trucks, port operations, and a lot of sensors. They've hired us for a full penetration test this semester. Every lab in this course is a new phase of that engagement.

Before any real testing starts, Sacbé wants proof that our new consultant can reach their network properly and that the consultant has **read and accepted the Rules of Engagement**. Their IT team left a "welcome kit" of tokens on a few of their everyday public services. Each token is waiting for you, one command away.

No hacking today. Just connect, look, and read carefully. That habit is the foundation of everything that follows.

*(Sacbé Logistics and Balam Security are fictional organizations created for this course.)*

## 2. Rules of Engagement

For this engagement, you are authorized to connect **only** to the two Sacbé hosts listed in the ROE, **inside your own lab environment**. The full ROE is on your Kali desktop and is Part A of this lab.

> 🎩 **Ethical hacking reminder.** The ROE is your written authorization, the document that separates a penetration tester from a criminal. In Mexico, accessing computer systems without authorization is a federal crime (Código Penal Federal, Arts. 211 bis 1–7). Professionals never touch a system without one.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Identify the scope, limits and stop conditions of a penetration-testing engagement from its ROE |
| Understand | Explain what a client service (HTTP, FTP, DNS, SSH) reveals to anyone who connects to it |
| Apply | Use `curl`, `ftp`, `dig`, `ssh` and basic Linux commands to retrieve information from a server |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Compare cleartext and encrypted protocols, and infer facts about a network from evidence on a single host |

## 4. Before You Start

#### 📘 Background — Your lab environment
Your computer (the **host**) runs several **virtual machines (VMs)**: complete computers simulated in software, each with its own operating system, disk and network card. They're connected by **private virtual networks** that exist only inside your computer. That's why you can attack them safely and legally.

| Piece | What it is |
|---|---|
| **Kali Linux** | *Your* machine: a Linux distribution built for security testing, with hundreds of tools preinstalled. You work here all semester. You log in as user **`vagrant`** with password **`vagrant`**. |
| **Sacbé's servers** | The target machines, which play the client's company network. You'll only reach the ones the ROE allows. |
| **Vagrant** | The tool that builds and controls all the VMs from a recipe file (`Vagrantfile`). `vagrant up` starts everything. To add a lab to it, you run the course script `./lab deploy`, which uses Vagrant for you. |
| **`labctl`** | A small course helper inside Kali: `labctl check` tests that everything is up, `labctl register` links the environment to *you*. |

> 🌐 **Kali also has internet access** (through its first network card), because later labs research public information. That does **not** widen your authorization: in **this** lab the real Internet is **out of scope** (ROE §4). Later labs authorize specific public sources, each in its own ROE. Never assume today's permission covers tomorrow's technique.

#### 📘 Background — Terminal survival kit
Almost everything in this course happens in the **terminal**: you type a command, press Enter, and read the answer.

- **The prompt** (e.g. `vagrant@kali-A00123456:~$`) shows *user* @ *machine* : *current folder*. `~` means your home folder. When you SSH into another machine, the prompt changes. Always check it to know *where* you are.
- A command looks like `command -options arguments`, e.g. `ls -la /etc`.
- **Tab** auto-completes commands and file names. **↑** brings back previous commands. **Ctrl-C** stops a running command.
- Lost? `man <command>` opens the manual (`q` to quit), and `<command> --help` shows a short summary. Using these is a professional habit, not a weakness.
- `sudo` runs one command as the administrator (*root*). In your Kali VM you are the user `vagrant`, and `sudo` does **not** ask for a password. That is a convenience of this lab VM only: on real systems `sudo` asks for one, and your professor's servers will too.


1. **Build your environment** by following [Create/Update your Lab Environment](../../lab_environment/README.md) up to the point where the Kali desktop opens and you can log in (section 4, **stop before** `labctl register`).
2. **Register your environment.** In a terminal **inside Kali**, run the command below and type your student ID and the **personal lab seed** you received on Brightspace. Your prompt will then show your ID (open a new terminal to see it), and every lab will generate your personal tokens:
   ```bash
   labctl register
   labctl check            # every line should now be ✅
   git clone https://github.com/UAMayab/infosec.git ~/infosec    # the course files, inside Kali too
   ```
   Your host and Kali are two separate computers, so each one needs its own copy of the course files. Kali uses its copy for the report templates.

   Set Kali's clock to Mérida time too, so that the times in your logs are right and you can respect the ROE's schedule:
   ```bash
   sudo timedatectl set-timezone America/Merida
   date                    # should show the same time as your watch
   ```

   Then, on your **host** computer, save your clean baseline (details in the setup guide): `vagrant snapshot save baseline`.
3. **Deploy Lab 0.** This step runs on your **host computer** (the one that runs VirtualBox), *not* inside Kali. Open a terminal there, go to the folder that holds the `Vagrantfile`, and run:
   ```bash
   cd ~/infosec/lab_environment
   ./lab deploy lab00      # asks for the Lab 0 key (posted on Brightspace); the key is hidden as you type
   ```
   If it says the key is wrong, re-check for typos (dashes, spaces and capital letters don't matter). Then go back to Kali and run `labctl check` again: it should now also test the lab's services. Your Rules of Engagement file, `ROE.txt`, is now on the Kali desktop.
4. On the Kali desktop, open a terminal and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script) first):
   ```bash
   mkdir -p ~/lab00/images && cd ~/lab00
   cp ~/infosec/labs/lab00/report_template.md report.md
   script --log-timing lab00-1.timing lab00-1.log
   ```
5. 📸 **Screenshot 1:** the Kali desktop with your terminal showing `labctl check` all green. Your prompt must show your student ID. Save it as `images/01-labctl.png`.

## 5. Tasks

### Part A — Read the Rules of Engagement (Token T0)

#### 📘 Background — Rules of Engagement and `less`
A **penetration test** is a *legal* attack, but only because the owner of the systems gave written permission. The **Rules of Engagement (ROE)** is that permission. It says **what** you may test (*scope*), **when**, **how** (permitted and prohibited techniques), and **what to do if something goes wrong**. Professionals read it completely before typing a single command, because stepping outside it turns a security test into a crime.

`less` is a *pager*: it shows a long text file one screen at a time instead of dumping it all at once. Keys: **Space** next page, **b** back, **/word** search, **q** quit.

The ROE is on your desktop. Read it **all the way through**: it contains the SSH credentials for Part E, the hostname for Part D, and the answers to an upcoming quiz.

```bash
less ~/Desktop/ROE.txt        # Space = next page, b = back, q = quit
```
Token **T0** is at the very end, under the acknowledgement.

### Part B — The company website (Token T1)

#### 📘 Background — HTTP and `curl`
The web works on a **client–server** model. Your **client** (a browser or `curl`) sends an **HTTP request** to a **server**, and the server sends back an **HTTP response**. Web servers usually listen on **port 80** (HTTP) or **443** (HTTPS, the encrypted version).

A response has two parts:
```text
HTTP/1.1 200 OK                    ← status line: 200 = OK, 404 = not found, 403 = forbidden
Server: Apache/2.4.58 (Ubuntu)     ← headers: "metadata" about the response,
Content-Type: text/html               one "Name: value" per line. Browsers hide them.
                                   ← an empty line separates headers from the body
<html> ... </html>                 ← body: the page itself (HTML)
```
Inside HTML, anything between `<!--` and `-->` is a **comment**: the browser doesn't display it, but anyone who reads the source can.

**`curl`** is a command-line HTTP client. It shows you the raw response, with no browser hiding anything. `curl URL` prints the body; `curl -i URL` also *includes* the headers.

Web servers tell you more than the page you see. Ask for the page **and** the response headers:

```bash
curl -i http://www.sacbe.lab
```
Read the headers above the HTML, and read the HTML comments too. Then open `http://www.sacbe.lab` in Firefox on the Kali desktop.
📸 **Screenshot 2:** the website in Firefox → `images/02-website.png`.

<details><summary>💡 Hint</summary>

`-i` includes the HTTP response headers in the output. Developers often put "temporary" things in headers and comments, then forget them.

</details>

### Part C — The public file server (Token T2)

#### 📘 Background — FTP
**FTP (File Transfer Protocol)** is one of the oldest Internet protocols (1971!), still used to share and move files. The server listens on **port 21**. You log in, browse folders, and download (`get`) or upload (`put`) files.

- **Anonymous FTP:** many servers allow anyone to log in with the username `anonymous` and no real password, to publish public files.
- **FTP is cleartext:** usernames, passwords and files travel over the network *unencrypted*. Keep that in mind for the analysis questions.

Inside the `ftp>` prompt you use FTP's own commands: `ls` (list), `cd` (change folder), `get` (download to your current folder in Kali), `bye` (quit). Back in your normal shell, `cat` prints a file's contents to the screen.

Sacbé shares documents over FTP, and anyone may log in as `anonymous`:

```bash
ftp www.sacbe.lab
# Name: anonymous     Password: (just press Enter)
ftp> ls
ftp> cd pub
ftp> get welcome.txt
ftp> bye
cat welcome.txt
```

<details><summary>💡 Hint</summary>

If the `ftp` client gives you trouble: `curl ftp://www.sacbe.lab/pub/welcome.txt`

</details>

### Part D — The company DNS (Token T3)

#### 📘 Background — DNS and `dig`
Computers talk to each other using **IP addresses** (e.g. `203.0.113.1`), but people prefer **names** (e.g. `www.sacbe.lab`). The **Domain Name System (DNS)** is the Internet's phone book: it translates names into addresses and stores other information about a domain. DNS servers listen on **port 53**.

DNS stores information as **records**, and each record has a **type**:

| Type | Holds | Example use |
|---|---|---|
| `A` | an IPv4 address | `www.sacbe.lab → 203.0.113.1` |
| `MX` | the domain's mail servers | where to deliver email for `@sacbe.lab` |
| `NS` | the domain's name servers | who is authoritative for `sacbe.lab` |
| `CNAME` | an alias to another name | `shop → www` |
| `TXT` | free text | anti-spam rules (SPF), proofs of domain ownership for cloud services… and sometimes things that shouldn't be public |

**`dig`** ("domain information groper") asks a DNS server a question and shows the whole answer. `dig www.sacbe.lab` asks for the `A` record; `dig TXT name` asks for the `TXT` record of *name*. In the output:
- **QUESTION SECTION:** what you asked
- **ANSWER SECTION:** the answer (look for your token here)
- **SERVER:** the IP address of the DNS server that answered you

Attackers love DNS because it's public by design and often reveals more about a company than intended. That's why it's one of the first things checked in **footprinting** (Week 1).

DNS isn't only for turning names into IP addresses. Companies publish all sorts of text records. The ROE (§4) names the record that holds your token. Query it:

```bash
dig TXT <record-name-from-the-ROE>
```
In the output, find the `ANSWER SECTION` and the `SERVER:` line (who answered you?).

### Part E — Log in to the server and profile it (Tokens T4, T5)

#### 📘 Background — SSH, banners and hidden files
**SSH (Secure Shell)** gives you a terminal on a *remote* computer, as if you were sitting in front of it. Everything, including your password, travels **encrypted**. The server listens on **port 22**. `ssh user@host` connects as *user* to *host*.

- **First connection:** SSH shows the server's *key fingerprint* and asks `Are you sure you want to continue connecting (yes/no)?`. Type `yes`. This identifies the server, so you'd notice if someone impersonated it later.
- When you type the password, **nothing appears on screen**, not even `*`. That's normal.
- **Banner / MOTD:** after logging in, many servers print a "message of the day" from `/etc/motd`. Admins use it for notices, and it sometimes says more than it should.
- Look at your **prompt**: it now shows the *server's* name. Commands you type run **on the server**, not on Kali, until you type `exit`.

**Hidden files:** in Linux, any file or folder whose name starts with a dot (`.bashrc`, `.ssh/`) is hidden from a plain `ls`. `ls -la` shows **a**ll files in a **l**ong format:
```text
-r--------  1 intern intern  52 Jan  8 10:00 .example
│└┬┘└┬┘└┬┘    └─┬──┘ └─┬──┘  │                └ name (dot = hidden)
│ │  │  │       │      │     └ size in bytes
│ │  │  │       owner  group
│ │  │  └ permissions for everyone else (r=read, w=write, x=execute)
│ │  └ permissions for the group
│ └ permissions for the owner
└ type: - = file, d = directory
```

Use the credentials from the ROE (§7):

```bash
ssh <username>@www.sacbe.lab
```
1. **Token T4** is in the welcome message (the *banner* or *MOTD*) you see right after logging in.
   📸 **Screenshot 3:** your terminal showing the login and the banner → `images/03-ssh-banner.png`.
2. **Token T5** is in a **hidden file** in your home directory. In Linux, a file whose name starts with `.` is hidden from a normal `ls`:
   ```bash
   ls        # no hidden files
   ls -la    # all files, including hidden ones
   cat <the-hidden-file>
   ```
3. **Profile the server.** A professional always records where they are and what the system looks like. Run each command and fill in the **Server Profile** table in your report:

| # | Question | Command | What it tells you |
|---|---|---|---|
| 1 | What is the server's hostname? | `hostname` | The machine's name on the network. Confirms *where* you are. |
| 2 | Which operating system and version? | `cat /etc/os-release` | The Linux distribution and release. Attackers use it to look up known vulnerabilities. |
| 3 | Which kernel version? | `uname -r` | The kernel is the core of the OS. Old kernels can allow privilege escalation. |
| 4 | CPU architecture and number of cores? | `uname -m` · `nproc` | `x86_64` = 64-bit Intel/AMD. It matters when you compile or choose exploits. |
| 5 | Total and available memory? | `free -h` | `-h` = human-readable (MB/GB). Shows how big and busy the machine is. |
| 6 | Size and usage of the root disk (`/`)? | `df -h /` | `/` is the top of the Linux file system ("root" of all folders). |
| 7 | How long has it been running? | `uptime -p` | A long uptime often means it hasn't been rebooted, so it may be missing updates. |
| 8 | Who are you on this system (user, groups)? | `id` | Your user ID (uid) and groups. Groups decide what you're allowed to do. |
| 9 | Which accounts can log in with a shell? | `grep -E 'sh$' /etc/passwd` | `/etc/passwd` lists every account; `grep` keeps only lines ending in `sh` (bash, sh, zsh): accounts that can get a terminal. |
| 10 | Which network interfaces and IP addresses does it have? | `ip -br addr` | `-br` = brief. Each interface is a network card; each IP shows a network the machine is connected to. |
| 11 | Which TCP ports is it listening on? | `ss -tln` | `ss` = socket statistics; `-t` TCP, `-l` listening, `-n` numbers. Each listening port is a service waiting for connections. Read the *Local Address* column carefully (see the box below the table). |
| 12 | Can your user run commands as root? | `sudo -l` | Lists what you may run as administrator. It asks for *your* password (the one you used to log in; nothing shows as you type). "may not run sudo" means you can't. |

#### 📘 Background — Reading `ss -tln`
Each line of `ss -tln` is one service waiting for connections. The column that matters most is **Local Address:Port**: *who can reach this service, and on which port*. An annotated example from a *different* machine:

```text
State   Recv-Q  Send-Q   Local Address:Port    Peer Address:Port
LISTEN  0       128            0.0.0.0:22           0.0.0.0:*     ← 0.0.0.0 = every network card: reachable over the network
LISTEN  0       511                  *:8080               *:*     ← * (or [::]) also means every address
LISTEN  0       128          127.0.0.1:5432         0.0.0.0:*     ← 127.x.x.x = "loopback": only programs ON this machine can connect
LISTEN  0       4096     127.0.0.53%lo:53           0.0.0.0:*     ← also loopback (the %lo suffix names the interface)
```
- The part after the last `:` is the **port**. A service listening on `127.0.0.1` is invisible from other computers: connecting to it from Kali is impossible, so it is not something a remote attacker (or you, in this engagement) can talk to.
- A service on `0.0.0.0` or `*` is **exposed**: anyone who can reach the machine's network cards can try it. Exposed services are what attackers and defenders both care about.

Type `exit` to log out of the server when you're done.

> 🧭 **Careful with what you find.** Some answers may point to systems that are **not** in your scope. Check the ROE before you touch anything you didn't expect, and write down what you saw.

### ★ Bonus — The help desk (Token T6, +5)

#### 📘 Background — Ports and `netcat`
One server can offer many services at once. **Ports** tell them apart: each service listens on a number from 1 to 65535 (HTTP 80, SSH 22, FTP 21, DNS 53…). Port numbers are a convention, though, and a service can listen on *any* port.

**`nc` (netcat)** is the "Swiss Army knife" of networking: it opens a raw TCP connection to `host port` and shows whatever the service sends, with no protocol rules. `nc host port` connects; **Ctrl-C** quits. Many services announce themselves the moment you connect. Reading that greeting is called **banner grabbing**.

Sacbé's help desk runs a very old-fashioned service on `www.sacbe.lab` that greets anyone who connects to it. Nobody gave you the port. Find it, connect to it, and collect the token.

<details><summary>💡 Hint</summary>

Use the `ss -tln` list from Part E. Cross out the ports bound only to `127.…` (Kali can't reach those), and the services you already used (21, 22 and 80). Which exposed port is left? A tool that opens a raw TCP connection is in your toolbox.

</details>

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a section, a log line or a screenshot).

1. **Cleartext vs. encrypted.** You logged in to FTP (Part C) and to SSH (Part E). If someone on the same network were capturing traffic, what could they see in each session, and why the difference? Which of Sacbé's two services would you recommend they keep, and what would you tell them about the other?
2. **Information leaks.** Tokens T1 and T3 were sitting in an HTTP header and a DNS record, places most users never look. Give one realistic example of sensitive information a company might leak the same way, and explain how an attacker could use it in the next phase of an attack.
3. **Reading the network from one host.** Look at your answers to rows 10 and 11 of the Server Profile. What can you **infer** about how Sacbé's network is built? Does anything suggest there's more to the network than the two hosts in your scope? According to the ROE, what must you do about it, and why does that rule exist?
4. **The ROE in the real world.** Pick **one** rule from the ROE and explain what could go wrong, for the client and for the tester, if a consultant ignored it.

## 7. Submission

Fill in `~/lab00/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab00_<studentID>/
├── report.md
├── images/
│   ├── 01-labctl.png
│   ├── 02-website.png
│   └── 03-ssh-banner.png
├── lab00-1.log        ← plus lab00-2.log/.timing, etc. if you recorded more than once
└── lab00-1.timing
```

```bash
cd ~ && cp -r lab00 lab00_<studentID> && zip -r lab00_<studentID>.zip lab00_<studentID>
```
Upload `lab00_<studentID>.zip` to the **Lab 00** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T0–T5 (and T6 if found) are in the report, and each one appears in a session log
- [ ] The Server Profile table has all 12 rows
- [ ] The 3 screenshots display in the preview (Appendix B)
- [ ] Personal Take Away, Lab Feedback and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab00-1.timing lab00-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab00-2.timing lab00-2.log` |
| **Read** a log | `less -R lab00-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab00-1.timing lab00-1.log` |

**Tips**
- Start `script` **before** your first lab command, and only once. Don't start a recording inside another recording.
- Everything you type that appears on screen is recorded. Never type personal passwords while recording. (The Sacbé lab password is fine.)
- Lost track of whether you're recording? Run `ps -o comm= $PPID`. If it prints `script`, you are.
- Open a new terminal tab? That tab is **not** recorded. Start a new numbered pair there.
- Practice now: record a 1-minute session, `exit`, then replay it with `scriptreplay`. It's satisfying.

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
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab00/images/` (select a region) or the **Print Screen** key.
- Always link images with a **relative path** (`images/…`), never a full path such as `/home/vagrant/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab00 && pandoc report.md -s --metadata title="Lab 00" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
