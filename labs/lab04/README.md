# Lab 04 — Operation ROLL CALL

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 2 · Module 04 Enumeration |
| **Type** | Individual · take-home |
| **Estimated time** | 4–5 hours, including the report |
| **Points** | 100 (+5 bonus) · counts toward Midterm I |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **Don't break the door. Ask who lives there.** In [Lab 03](../lab03/README.md) you found open doors. Many services will politely tell a stranger who the users are, what is shared and how the network is built. Collecting those answers is called **enumeration**, and it needs no exploit at all.

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T1–T5** | 25 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Task evidence** (Parts A–D) | 20 | Hosts table, accounts table and service facts complete and correct, each with the command that produced it; the 2 screenshots present | −1 per missing or wrong row | Tables missing |
| C | **Analysis questions** (3 × 5) | 15 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* you found | Missing, wrong, or generic |
| D | **Evidence quality** | 10 | Session log(s) cover all your work; the screenshots are readable; your prompt shows your student ID; `users.txt` and `loot/` included | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one mistake, or none proved | Missing |
| | **Total** | **100** | | | |
| ★ | **Bonus token T6** | +5 | Found, and you explain the chain of leaks that led to it | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

---

## 1. Mission Briefing

Something changed at Sacbé Logistics since your last scan. To help the new warehouse in Progreso, the systems administrator "opened a few things for a couple of weeks": mail, a shared folder and some monitoring. A second DNS server is also being prepared.

The IT manager is worried, and asks you:

> *"He says nothing is at risk because nobody has the passwords. Fine: show me what somebody WITHOUT a password can learn about us."*

You will call the roll: names, accounts, shares, addresses and habits, all obtained by asking politely.

*(Sacbé Logistics and Balam Security are fictional organizations created for this course. Every person in this lab is fictional too.)*

## 2. Rules of Engagement

This lab happens **entirely inside your lab environment**.

| | |
|---|---|
| **In scope** | `203.0.113.1`, on these services: DNS (53), NTP (123/udp), SNMP (161/udp), NetBIOS and SMB (137/udp, 139, 445) and SMTP (25) |
| **Out of scope** | Every other address, **including the internal ones you will discover in this lab**, and the real Internet |
| **Allowed** | Queries, *anonymous* sessions, listing shares, reading and downloading files that need no password, and asking the mail server whether an account exists |
| **Not allowed** | Guessing or trying passwords, logging in as anybody, sending email (never use the `DATA` command), writing or deleting files, and changing any setting |

If you find the address of an internal machine, **write it down as a finding and leave it alone**.

> 🎩 **Ethical hacking reminder.** An open folder is not an invitation. You may read these files because your client authorized it in writing. If you find an open share on a network where you have no permission, close it and tell the owner. And collect only what your report needs: account names are personal data.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Name the services that enumeration targets, and their ports |
| Understand | Explain what a zone transfer, an SNMP community, a null session and `VRFY` are, and why each one was invented |
| Apply | Use `dig`, `ntpq`, `snmpwalk`, `smbclient`, `rpcclient`, `enum4linux-ng` and `smtp-user-enum` to collect information without a password |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Combine facts from different services, detect when a tool is wrong, and decide which leak matters most |

## 4. Before You Start

1. **Finish Lab 03 first**: this lab opens new ports. Then update your files and **deploy this lab on your host computer** (not inside Kali). The key is posted on Brightspace:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy lab04        # asks for the Lab 04 key (hidden as you type)
   ```
   Lab 04 builds on the deployments of Labs 00 to 03.
2. In Kali, check that everything is green: `labctl check`
3. Open a terminal in Kali and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   mkdir -p ~/lab04/images ~/lab04/loot && cd ~/lab04
   cp ~/infosec/labs/lab04/report_template.md report.md
   script --log-timing lab04-1.timing lab04-1.log
   ```
   The `loot/` folder is for the files and outputs you collect. To see an output **and** save it, add `| tee loot/<name>.txt` to any command.
4. **See what changed.** Scan the address again and compare the result with your Lab 03 scan:
   ```bash
   sudo nmap -n 203.0.113.1
   sudo nmap -n -sU -p 53,123,137,161 203.0.113.1
   ```

## 5. Tasks

### Part A — DNS and NTP: the phone book and the clock (Token T1)

#### 📘 Background — DNS zone transfers
You know DNS from Labs 01 and 02: you ask for **one name** and get **one answer**. All the records of a domain together are called a **zone**.

A company usually has at least two DNS servers, so that one can fail. The second one needs a copy of the zone, and it gets it with a **zone transfer**, a special request called **AXFR** that says "give me everything". It is meant **only** for the company's own second server. If the first server answers *anyone*, a stranger gets the full list of machines in one second, with no wordlist and no guessing. It uses **TCP** port 53, because the answer is big (normal queries use UDP 53).

```bash
dig AXFR ejemplo.lab @192.0.2.53      # AXFR = the whole zone    @ = the server you ask
```
Annotated example (invented domain):
```text
ejemplo.lab.          3600 IN NS   ns1.ejemplo.lab.
intranet.ejemplo.lab. 3600 IN A    10.0.0.12        ← an internal (private) address, published by accident
old-crm.ejemplo.lab.  3600 IN CNAME crm.vendor.example.
```
Private ranges (they never work from the Internet, so a public DNS server should not mention them): `10.0.0.0/8`, `172.16.0.0/12` and `192.168.0.0/16`.
If the server is configured well, you get `; Transfer failed.`

#### 📘 Background — NTP
**NTP** (Network Time Protocol, UDP 123) keeps clocks synchronized. Time matters for security: logs, certificates and logins all depend on it. Servers form a chain: a **stratum 1** server has an atomic or GPS clock, stratum 2 asks stratum 1, and so on. A server that answers *control* questions from strangers reveals its operating system, its software version and its time sources.

| Command | What it asks | What it tells you |
|---|---|---|
| `ntpq -c rv <server>` | "read your variables" | software version, system, kernel release, stratum |
| `ntpq -pn <server>` | "who are your peers?" | the servers it gets the time from (in corporate networks, often internal machines) |
| `ntptrace <server>` | follows the chain up to its source | the whole path. (It needs every server of the chain to answer, and most public ones refuse, so don't use it in this lab) |

**Tasks**
1. Ask for the zone transfer of `sacbe.lab`. Save it in `loot/`.
2. 🔑 **Token T1** is in a record that you could never have guessed with a wordlist.
3. **Fill the hosts table** in your report: every name with its address, whether the address is public or private, what its name suggests, and **whether you already knew it** from Labs 01 to 03.
4. Query the NTP service with both `ntpq` commands. Report the software and version, the operating system and kernel release, the stratum and the time source.

### Part B — SNMP: the talkative monitor (Token T2)

#### 📘 Background — SNMP
**SNMP** (Simple Network Management Protocol, UDP 161) lets administrators monitor routers, printers and servers from one place. Each device runs an **agent** that answers questions about itself.

- **OID and MIB.** Every fact has a numeric address, the **OID** (object identifier), such as `1.3.6.1.2.1.1.5.0` for the device's name. OIDs form a tree. A **MIB** is the dictionary that translates numbers into names. Kali shows numbers, because the dictionaries are a separate download.
- **Community string.** In versions 1 and 2c, the only "password" is a word called the *community*, and it travels **in clear text**. The factory default is **`public`** for reading. Version 3 adds real users and encryption.

| Command | What it does |
|---|---|
| `onesixtyone <address> <community>` | checks quickly whether a community works |
| `snmpwalk -v2c -c <community> <address> <OID>` | "walks" one branch of the tree and prints everything below it |
| `snmp-check <address>` | runs many walks and prints a readable summary |

Useful branches:

| OID | What it tells you |
|---|---|
| `1.3.6.1.2.1.1` | system: description, contact, name, location |
| `1.3.6.1.2.1.4.20.1.1` | **all** the IP addresses of the device |
| `1.3.6.1.2.1.25.4.2.1.2` | names of the running programs |
| `1.3.6.1.2.1.25.4.2.1.5` | the **arguments** each program was started with |

Annotated example (invented device):
```text
iso.3.6.1.2.1.1.5.0 = STRING: "printer-3f"           ← the name
iso.3.6.1.2.1.4.20.1.1.10.0.0.9 = IpAddress: 10.0.0.9   ← one of its addresses
iso.3.6.1.2.1.25.4.2.1.5.812 = STRING: "-u www --port 8080"   ← arguments of process number 812
```
**Why arguments matter.** Many administrators start programs with settings, and even passwords, on the command line. On any system, the list of processes shows them to everybody.

**Tasks**
1. Confirm that the default community works.
2. Walk the *system* branch. Report the description, the contact, the name and the location.
3. Walk the *IP addresses* branch. One device, how many networks? Relate each address to what you know from Lab 03 and Part A.
4. 🔑 **Token T2:** list the program arguments (add `| grep -v '""'` to hide the empty ones) and read them all. One program shows much more than it should. Write down **everything** it reveals: you will need it later.

### Part C — SMB: the open folder and the list of names (Tokens T3, T4)

#### 📘 Background — NetBIOS, SMB and null sessions
**SMB** (Server Message Block, TCP 445) is how Windows shares folders and printers. On Linux, the program that speaks SMB is **Samba**. Older networks also use **NetBIOS** (UDP 137 for names, TCP 139 for sessions): it gives each machine a name of up to 15 letters, plus a code that says what it does (`<20>` = file server, `<00>` = workstation).

- A **share** is a folder offered on the network, written `//server/share`. A share whose name ends in `$` is **hidden**: servers and tools leave it out of the normal list, but anybody who knows its name can still ask for it. `IPC$` is a special one, used to talk to the server itself.
- A **null session** is a connection with an **empty user name and an empty password**. It was designed so that computers could find each other. If the server allows it, a stranger can ask for the list of shares, the list of users and the password policy.
- Each account has a number called a **RID**, and flags called **acb** (account control bits). `0x10` is a normal account. The bit `0x01` means that the account is **disabled**.

| Command | What it does |
|---|---|
| `nmblookup -A <address>` | shows the NetBIOS name table |
| `smbclient -N -L //<address>` | lists the shares (`-N` = no password, `-L` = list). The final "SMB1" error is normal: that old version is off |
| `smbclient -N //<address>/<share>` | opens a share. Inside: `ls`, `cd`, `get <file>`, `exit`, as in FTP |
| `rpcclient -U "" -N <address>` | a console for direct questions: `srvinfo`, `enumdomusers`, `querydispinfo` (users with their descriptions), `getdompwinfo` |
| `enum4linux-ng -A <address>` | runs all of the above, and more, in one go |

Annotated example of `querydispinfo` (invented):
```text
index: 0x1 RID: 0x3e8 acb: 0x00000010 Account: jperez  Name: Juan Perez  Desc: Temp password in his drawer
                          ↑ flags                                              ↑ free text that ANYONE can read
```

**Tasks**
1. Read the NetBIOS name table and list the shares with a null session.
2. 🔑 **Token T3:** try to open each share without a password. Report which ones open and which ones refuse. Download what you can read into `loot/`, and read it.
3. Get the list of users **by hand** with `rpcclient`. **Fill the accounts table**: account, full name, description, flags.
4. 🔑 **Token T4** is where an administrator left a note.
5. Now run `enum4linux-ng -A 203.0.113.1 | tee loot/enum4linux.txt` and compare. Report the **password policy** (minimum length, complexity, lockout) and the **operating system** that the tool believes it found. Keep that last answer for question 2.
   📸 **Screenshot 1:** the accounts found by `rpcclient` or `enum4linux-ng`. Save it as `images/01-accounts.png`.

### Part D — SMTP: is this person at home? (Token T5)

#### 📘 Background — SMTP and VRFY
**SMTP** (Simple Mail Transfer Protocol, TCP 25) is how mail servers hand messages to each other. It is a **text conversation**: you can type it yourself. Each answer starts with a number.

| You type | Meaning |
|---|---|
| `VRFY <user>` | "verify: does this mailbox exist?" It was invented in the 1980s to help administrators |
| `EXPN <list>` | "expand: who is on this mailing list?" (most servers refuse it today) |
| `MAIL FROM:<address>` then `RCPT TO:<address>` | the start of a real message. The server's answer to `RCPT TO` can also reveal whether a mailbox exists |
| `QUIT` | goodbye |

| Code | Meaning |
|---|---|
| `250`, `252` | yes, or "I won't confirm it, but I would accept mail for that user" |
| `550` | refused. **Read the text after the number: it says why** |
| `502`, `500` | command disabled or unknown |

Annotated example (invented server):
```text
$ nc 192.0.2.25 25
220 mail.ejemplo.lab ESMTP            ← greeting: name, sometimes the software
VRFY maria
252 2.0.0 maria                       ← exists
VRFY zzz
550 5.1.1 <zzz>: User unknown         ← doesn't exist
QUIT
```
**`smtp-user-enum`** repeats this for a whole list: `smtp-user-enum -M VRFY -U users.txt -t <address>` (`-M` = method, `-U` = file with one name per line, `-t` = target).

**Why it matters.** A valid user name is half of a login. Attackers use the confirmed list for password guessing (next week's topic) and for phishing.

**Tasks**
1. Connect with `nc 203.0.113.1 25`, and type a `VRFY` for one account that you know exists and one that you invent. Compare the answers.
2. Create `users.txt` with **at least 12 candidates**: people from Sacbé's team page (Lab 02) written in the account format that you discovered, all the accounts from Part C, and typical system names such as `root`, `admin`, `postmaster` and `backup`. Run `smtp-user-enum` with it.
3. **Add a column to your accounts table**: confirmed by SMTP, yes or no.
4. 🔑 **Token T5:** in Part C, one account had different flags from all the others. What did `smtp-user-enum` say about it? Now ask the server about it **by hand**, and read the complete answer.
   📸 **Screenshot 2:** your conversation by hand with the mail server. Save it as `images/02-smtp.png`.

#### ★ Bonus — The share nobody listed (Token T6, +5)
Something you wrote down in Part B lets you open a door in Part C that no list shows. Find it, read what is there, and explain the **chain** in your report: which service leaked what, and why neither leak looks serious by itself.

(In the shell, `$` has a special meaning, so put share names that contain it between **single** quotes: `'//server/name$'`.)

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a loot file, a log line or a screenshot).

1. **Roll call.** Without a single password, build the picture an attacker would have: the network map (names, addresses, networks), the people (accounts, roles, status) and the weak points. Then name the **one account** you would target next if you were the attacker, and defend your choice with at least **three** facts from **different** services.
2. **When tools are wrong.** Find **two** cases in this lab where a tool gave you a wrong or incomplete answer (compare the operating system reported by `enum4linux-ng` with your other evidence, and the output of `smtp-user-enum` with what the server really said). For each one, explain **why** the tool was wrong and how you noticed.
3. **Close it without breaking it.** The warehouse still needs its mail and its shared folder. For **each** of the five services (DNS, NTP, SNMP, SMB, SMTP), propose the smallest change that stops the leak and keeps the service working. Then order the five by urgency and justify the first one.

## 7. Submission

Fill in `~/lab04/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab04_<studentID>/
├── report.md
├── users.txt          ← your list of candidates
├── images/
│   ├── 01-accounts.png
│   └── 02-smtp.png
├── loot/              ← the outputs and files you collected
├── lab04-1.log        ← plus lab04-2.log/.timing, etc. if you recorded more than once
└── lab04-1.timing
```

```bash
cd ~ && cp -r lab04 lab04_<studentID> && zip -r lab04_<studentID>.zip lab04_<studentID>
```
Upload `lab04_<studentID>.zip` to the **Lab 04** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T1–T5 (and T6 if found) are in the report, and each one appears in a session log
- [ ] The hosts table and the accounts table are complete
- [ ] The 2 screenshots display in the preview (Appendix B); `users.txt` and `loot/` are in the zip
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab04-1.timing lab04-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab04-2.timing lab04-2.log` |
| **Read** a log | `less -R lab04-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab04-1.timing lab04-1.log` |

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
| Image | `![accounts found with a null session](images/01-accounts.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, a second terminal) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab04/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-accounts.png`, `02-smtp.png`.
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab04 && pandoc report.md -s --metadata title="Lab 04" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
