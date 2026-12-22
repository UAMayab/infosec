# Lab 03 — Operation HARBOR LIGHTS

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 2 · Module 03 Scanning Networks |
| **Type** | Individual · take-home |
| **Estimated time** | 4–5 hours, including the report |
| **Points** | 100 (+5 bonus) · counts toward Midterm I |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **From reading to knocking.** In Labs [01](../lab01/README.md) and [02](../lab02/README.md) you learned names. A name is only a promise: now you find out which machines are really there, which doors they have open, and what is behind each door. Like a lighthouse, you sweep the dark water and write down what shines back, and also what *doesn't*.

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T1–T5** | 25 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Task evidence** (Parts A–D) | 20 | Discovery table, port table and firewall rule complete and correct, each with the command that produced it; the 2 screenshots present | −1 per missing or wrong row | Tables missing |
| C | **Analysis questions** (3 × 5) | 15 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* you found | Missing, wrong, or generic |
| D | **Evidence quality** | 10 | Session log(s) cover all your work; the screenshots are readable; your prompt shows your student ID; `scans/` folder included | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one mistake, or none proved | Missing |
| | **Total** | **100** | | | |
| ★ | **Bonus token T6** | +5 | Found, and you explain why the firewall rule fails | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100. The bonus can make up for points lost elsewhere.

---

## 1. Mission Briefing

Sacbé Logistics read your reconnaissance report and got nervous. Their IT manager, Ana Canul, wrote back:

> *"You found names we had forgotten. I have a list of our machines, but I no longer trust it. Scan our public block and our server network and tell me what is REALLY there. One more thing: a colleague swears that a machine that doesn't answer ping can't be found. Is that true?"*

You will build the **inventory** she needs: every live machine, every open port, and the software behind it. And you will answer her question with evidence.

*(Sacbé Logistics and Balam Security are fictional organizations created for this course.)*

## 2. Rules of Engagement

This lab happens **entirely inside your lab environment**.

| | |
|---|---|
| **In scope** | `203.0.113.0/24` (Sacbé's public block) and `10.10.10.0/24` (Sacbé's server network) |
| **Out of scope** | `192.168.50.0/24` (the office network), your own home or campus network, and **every address on the real Internet** |
| **Allowed** | Host discovery, TCP and UDP port scans, version and OS detection, the `nmap` scripts named in this sheet, Metasploit modules of the type `auxiliary/scanner`, and connecting to an open port to read what it says |
| **Not allowed** | Login attempts of any kind, `exploit/` modules, vulnerability or brute-force scripts (`--script vuln`, `brute`, `exploit`, `dos`), and flooding (`-T5`, `--min-rate` above 5000) |

⚠️ **Read the address before you press Enter.** Your Kali machine can also reach the real Internet, so a typo such as `203.0.13.0/24` would scan strangers. Copy the ranges from this table.

> 🎩 **Ethical hacking reminder.** A port scan sends packets to someone else's computer. Without written permission it can break the provider's terms of service and, in several countries, the law. In Mexico, access without authorization to systems is covered by articles 211 bis 1 to 7 of the *Código Penal Federal*. The scope table above is your permission slip, and it ends where the table ends.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Name the TCP flags and the port states that `nmap` reports |
| Understand | Explain how a SYN scan, a connect scan and a UDP scan decide that a port is open |
| Apply | Use `nmap`, `arp-scan`, `nc` and Metasploit to inventory a network, and save the results |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Deduce what a firewall allows, and how many machines really exist, from the way ports do *or don't* answer |

## 4. Before You Start

1. Update your files and **deploy this lab on your host computer** (not inside Kali). The key is posted on Brightspace:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy lab03        # asks for the Lab 03 key (hidden as you type)
   ```
   Lab 03 needs the deployments of Labs 00 and 01 too. Finish this lab **before** you deploy Lab 04, because Lab 04 opens more ports and your results would no longer match.
2. In Kali, check that everything is green: `labctl check`
3. Open a terminal in Kali and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   mkdir -p ~/lab03/images ~/lab03/scans && cd ~/lab03
   cp ~/infosec/labs/lab03/report_template.md report.md
   script --log-timing lab03-1.timing lab03-1.log
   ```

**Save every scan.** Professionals never keep results only on the screen. Add `-oN scans/<name>.txt` to any `nmap` command, and the same text you see is also saved in a file (`-oA scans/<name>` saves three formats at once). Your `scans/` folder is part of what you submit.

**Use `sudo` with nmap.** Most techniques in this lab build packets by hand ("raw" packets), and only the administrator may do that.

## 5. Tasks

### Part A — Who is out there? (Token T1)

#### 📘 Background — Host discovery
Before you look for open doors, you need to know which houses exist. **Host discovery** sends something small to every address of a range and waits for *any* answer. "Any" is the key word: even an answer that says "go away" proves that somebody is home.

| Method | What it sends | An answer means | `nmap` option |
|---|---|---|---|
| **ICMP echo** ("ping") | *echo request* (ICMP type 8) | *echo reply* (type 0): the machine is up and willing to say so | `-PE` |
| **ICMP timestamp** | "what time is it?" (type 13) | *timestamp reply* (type 14). Administrators who block ping often forget this one | `-PP` |
| **ARP** | "who has address X?", shouted to the whole local network | the hardware (**MAC**) address of the owner | automatic on your own network |
| **TCP SYN** | the first packet of a normal connection, to a port you choose | *any* TCP answer, "yes" or "no" | `-PS<ports>` |

**ICMP** (Internet Control Message Protocol) is the network's own messaging service: it carries error reports and tests, and `ping` uses it. Nothing forces a machine to answer it.
**ARP** (Address Resolution Protocol) is different. On a local network, computers deliver data by MAC address, so before anyone can send you *anything*, they must ask for yours. A machine that ignores ARP cannot use the network at all. The limit is that ARP never crosses a router: it only works for machines on **your own** network segment.

Two commands to know:
```bash
sudo nmap -sn -n 192.0.2.0/24        # -sn: discovery only, no port scan   -n: don't look up names (faster, quieter)
sudo arp-scan -I eth1 192.0.2.0/24   # ARP only. -I: the network card to use. In Kali, eth1 is the lab's public side
```
When the target is on your own segment, `nmap` uses ARP **even if you ask for something else**. To see what the other methods would find by themselves, add `--disable-arp-ping`.

Annotated example (invented addresses):
```text
Nmap scan report for 192.0.2.7
Host is up (0.00031s latency).                              ← it answered something
MAC Address: 00:00:5E:00:53:07 (name of the card's maker)   ← learned through ARP: same segment as you
Nmap done: 256 IP addresses (4 hosts up) scanned in 2.1 seconds
```
Your own machine (`203.0.113.66`) appears in the list too: don't report yourself as a finding.

**Why it matters.** Attackers look for the machine that *isn't* on the list, because nobody patches what nobody remembers. Defenders run the same scan every week for the same reason.

**Tasks**
1. Sweep the public block with ARP, twice: with `arp-scan` and with `nmap -sn`.
2. For each machine you found (except yours), try the methods **one at a time**: a normal `ping -c 2 <address>`, then `sudo nmap -sn -n --disable-arp-ping -PE <address>`, then the same with `-PP`, and add `--reason` to see *why* nmap decided.
3. **Fill the discovery table** in your report: one row per machine, one column per method (ping · `-PE` · `-PP` · ARP), ✔ or ✘.
4. Look up each address by name: `dig +short -x <address>`. You met one of these names in Labs 01 and 02.
5. 🔑 **Token T1:** run a default port scan of the machine you did *not* know (`sudo nmap -n <address>`), then connect to its open port with `nc -w 2 <address> <port>` and read what it says. (`nc`, netcat, opens a plain connection and shows whatever the other side sends. That greeting is called a **banner**.)

### Part B — Which doors are open? (Tokens T2, T3)

#### 📘 Background — Ports, TCP and the three answers
A machine has **65,535 TCP ports** and 65,535 UDP ports. A **port** is a numbered door, and a *service* is the program waiting behind it.

A TCP connection starts with the **three-way handshake**. Each packet carries **flags** that say what it is:

| Flag | Meaning |
|---|---|
| **SYN** | "I want to start a connection" |
| **ACK** | "I received your data; the next byte I expect is number N" |
| **RST** | "No. Stop." (reset) |
| **FIN** | "I'm done, let's close politely" |
| **PSH / URG** | "deliver this now" / "this part is urgent" |

A normal connection is `SYN →`, `← SYN+ACK`, `ACK →`. A scanner only needs the first two:

| You send SYN and get… | `nmap` says | What it tells you |
|---|---|---|
| **SYN+ACK** | `open` | a program is listening |
| **RST** | `closed` | nothing is listening, **but the machine is there** and no firewall stopped you |
| **nothing** (or an ICMP "prohibited") | `filtered` | something, usually a firewall, threw your packet away |

| Scan | How it works | Option |
|---|---|---|
| **SYN scan** ("half-open") | after the SYN+ACK it answers RST and never finishes the handshake. Fast; many applications never log it | `-sS` (default with `sudo`) |
| **Connect scan** | completes the handshake with the operating system's normal function. Works without `sudo`; the application can log it | `-sT` |

**The top-1000 trap.** By default `nmap` checks only the **1,000 most common** TCP ports, not all of them. `-p-` checks all 65,535, `-p 22,80` checks a list, and `-p 1-1024` a range.

#### 📘 Background — UDP, the quiet protocol
**UDP** has no handshake: you throw a message and hope. DNS (53), NTP (123) and SNMP (161) use it. That makes it hard to scan:

| You send a UDP message and get… | `nmap` says |
|---|---|
| a UDP answer | `open` |
| ICMP "port unreachable" | `closed` |
| nothing | `open\|filtered` (it can't tell: the program may have ignored a message it didn't understand, or a firewall dropped it) |

It is also **slow**. Linux sends only about one "port unreachable" message per second, so each *closed* port costs time. That is why people scan a few well-chosen UDP ports (`--top-ports 100`, about 2 minutes here) instead of all of them, and why forgotten UDP services survive for years.

Some names you may see in results: `echo` (7), `discard` (9), `qotd` (17) and `chargen` (19) are **test services from the 1980s**. They answer *any* message with text: an echo, a quote of the day, a stream of characters. They have no use today, and attackers abuse them to bounce and amplify traffic toward a victim.

To talk to a UDP service by hand: `echo hi | nc -u -w 1 <address> <port>` (`-u` = UDP, `-w 1` = give up after 1 second).

**Tasks**
1. **See a half-open scan.** Open a *second* terminal and watch the wire with `tcpdump`, a program that prints every packet that passes:
   ```bash
   sudo tcpdump -n -i eth1 host <address of the unknown machine> and tcp
   ```
   In your first terminal, scan **two ports only**, the open one and any closed one: `sudo nmap -n -sS -p <open>,<closed> <address>`. Then repeat with `-sT`. In tcpdump's output, `[S]` is SYN, `[S.]` is SYN+ACK, `[.]` is ACK and `[R]` or `[R.]` is RST.
   📸 **Screenshot 1:** the tcpdump terminal with both scans. Save it as `images/01-handshake.png`, and stop tcpdump with `Ctrl-C`.
2. Scan **all** the TCP ports of both public machines: `sudo nmap -n -p- <address>`. Write down which ports the default scan had missed.
3. 🔑 **Token T2** is on a service that the default scan missed. Ask nmap what it is with `sudo nmap -n -sV -p <port> <address>`: when nmap doesn't recognize a service, it prints the raw answer. If it looks like a web page, open it with `curl -i http://<address>:<port>/`.
4. 🔑 **Token T3:** scan the 100 most common UDP ports of the unknown machine. While you wait, start on question 1 of section 6. Then talk to what you find.
5. **Fill the port table**: machine, port, protocol, state, service.

### Part C — Behind the firewall (Token T4)

#### 📘 Background — Scanning through a router
`10.10.10.0/24` is **not** on your segment: your packets go through Sacbé's gateway, which is also a **firewall**. Two things change:
- **ARP no longer helps** (it doesn't cross routers).
- The firewall decides what enters. A firewall rule usually says "from outside, to this network, only these ports". Everything else is dropped in silence.

When you scan a remote network, `nmap -sn` (with `sudo`) tries four things on each address: ICMP echo, a SYN to port 443, an ACK to port 80 and an ICMP timestamp. If **none** gets an answer, nmap declares the machine *down* and doesn't scan it. Its message is honest: `Host seems down. If it is really up, but blocking our ping probes, try -Pn`.

So "down" means "nobody answered **the questions I asked**". You have two ways around it:
- **Ask better questions:** `-PS<port>` sends the SYN to the port *you* choose. Think about which ports a server is likely to expose to administrators.
- **Don't ask:** `-Pn` skips discovery and scans every address as if it were up. It is thorough and much slower.

**`--reason`** shows the evidence behind each state, including the **TTL** (*time to live*) of the answer. TTL is a counter that starts at a fixed number (64 on Linux, 128 on Windows) and that **every router on the path reduces by one**. A TTL of 64 therefore means that a Linux machine answered you *directly*; 63 means that its answer crossed one router.

**Tasks**
1. Discover the server network with the default method (`sudo nmap -sn -n 10.10.10.0/24`), then with `-PS` and a port of your choice. Repeat until you are convinced that you found everything, and list which method found which machine.
2. Scan the ports of each machine you found. Use `-Pn` for the one that "seems down", and add `--reason`. For one of these machines, find an example of **each** port state: open, closed and filtered.
3. 🔑 **Token T4:** the shy machine tells you its software version. Read it with `-sV`.
4. From the states you saw, **write down the firewall's rule** for this network, in one sentence.
5. Now scan a few ports of the *public* address with `--reason`: `sudo nmap -n --reason -p 22,43,53,80 203.0.113.1`. Compare the TTL of each port. Keep the result for question 2.

### Part D — What is behind each door? (Token T5)

#### 📘 Background — Versions, operating systems and scripts
- **Version detection (`-sV`)** connects to each open port, reads the banner or sends test questions, and compares the answers with a database of thousands of services. A version number is what turns "port 80 is open" into "this software has known problems". Unknown services make it slow: it can take a minute or two.
- **OS detection (`-O`)** sends odd packets and compares *how* the system answers (window sizes, option order, TTL) with a database. It needs at least one open and one closed port, and it gives a **guess with a percentage**, not a fact.
- **NSE** (Nmap Scripting Engine) runs small scripts on what was found. Useful and safe ones: `banner` (reads the greeting), `http-title` (title of a web page) and `ssl-cert`. Read about any script before you run it: `nmap --script-help <name>`.
- **TLS certificates.** The "S" in HTTPS: a server proves its identity with a certificate, a public document that names the hosts it is valid for. The field *Subject Alternative Name* lists **all** of them, so one certificate can reveal other machines.

```bash
sudo nmap -n -sV -p 22,80 192.0.2.7                             # versions
sudo nmap -n -O 192.0.2.7                                       # operating system
sudo nmap -n -p 80,443 --script http-title,ssl-cert 192.0.2.7   # two scripts
```

#### 📘 Background — Metasploit as a scanner
**Metasploit** is famous for exploits, but its **auxiliary/scanner** modules only look. Its real advantage is the **database**: every scan is stored, so you can ask questions across hundreds of machines. `msfconsole` is its console.

| Command | What it does | What it tells you |
|---|---|---|
| `sudo msfdb init` | creates the database (once, in the normal terminal; warnings about a *collation version* are harmless) | — |
| `db_status` | checks the connection | whether your results are being saved |
| `workspace -a harbor` | a separate project, like in recon-ng | — |
| `db_nmap <options>` | runs nmap and **stores** the result | the same as nmap |
| `hosts` · `services` | list what is stored | your inventory |
| `search type:auxiliary http title` | finds modules | the module's full name |
| `use <module>` → `show options` → `set RHOSTS <range>` → `run` | the cycle for every module | depends on the module |

`RHOSTS` is the target or range, and `THREADS` is how many machines to check at the same time.

**Tasks**
1. Run `-sV` on every open TCP port you have found so far, and `-O` on the two public machines. Add versions and OS guesses to your port table. Note the guesses that contradict each other or your other evidence.
2. Read the certificate of the machine that offers HTTPS (`--script ssl-cert`). List the names it is valid for.
3. In a normal terminal, run `sudo msfdb init`, and then:
   ```text
   msfconsole -q
   msf > db_status
   msf > workspace -a harbor
   msf > db_nmap -n -Pn -p 22,80,443 <the server-network machines you found, separated by spaces>
   msf > services
   ```
4. 🔑 **Token T5:** find the scanner module that reads the **title** of web pages, load it, look at its options, set `RHOSTS` to the server network and `THREADS` to 64, and run it.
   📸 **Screenshot 2:** the `services` table in Metasploit. Save it as `images/02-msf-services.png`.

#### ★ Bonus — The door that trusts a number (Token T6, +5)
One port on the unknown public machine is `filtered` while all its neighbors are `closed`. Somebody wrote a rule just for it.

**📘 Background.** Old firewall rules sometimes decide by the **source port**, for example "let DNS answers in" written as "accept anything that *comes from* port 53". But the sender chooses the source port, so anyone can pretend. In nmap the option is `--source-port <number>`, and in netcat it is `-p <number>` (both need `sudo` for numbers below 1024).

Open that door, read what is behind it, and explain in your report **why the rule fails** and what a correct rule would check instead.

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a scan file, a log line or a screenshot).

1. **"If it doesn't answer ping, it can't be found."** Answer Ana Canul's colleague. Compare the discovery methods you used on *both* networks: which machine did each one miss, and **why**? Which single method would you choose for each network, and what would you still not know?
2. **One address, how many machines?** Use the TTLs from Part C, the versions from Part D and your scans of both networks to deduce what really stands behind `203.0.113.1`. Which services does the gateway answer itself, and which ones does it pass to another machine? To which one? Explain your reasoning.
3. **Inventory and defense.** Compare what you found with what the client probably believes it has. Choose the **three** findings you would fix first and say exactly how. Then change sides: which of your scans was the easiest to notice, what would it look like in a log, and how could a defender find the forgotten machine before an attacker does?

## 7. Submission

Fill in `~/lab03/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab03_<studentID>/
├── report.md
├── images/
│   ├── 01-handshake.png
│   └── 02-msf-services.png
├── scans/             ← the files you saved with -oN / -oA
├── lab03-1.log        ← plus lab03-2.log/.timing, etc. if you recorded more than once
└── lab03-1.timing
```

```bash
cd ~ && cp -r lab03 lab03_<studentID> && zip -r lab03_<studentID>.zip lab03_<studentID>
```
Upload `lab03_<studentID>.zip` to the **Lab 03** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T1–T5 (and T6 if found) are in the report, and each one appears in a session log
- [ ] The discovery table and the port table are complete
- [ ] The 2 screenshots display in the preview (Appendix B), and `scans/` is in the zip
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab03-1.timing lab03-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab03-2.timing lab03-2.log` |
| **Read** a log | `less -R lab03-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab03-1.timing lab03-1.log` |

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
| Image | `![SYN and connect scans seen by tcpdump](images/01-handshake.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, a second terminal) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab03/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-handshake.png`, `02-msf-services.png`.
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab03 && pandoc report.md -s --metadata title="Lab 03" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
