# Lab 01 — Operation GLASS HOUSE

| | |
|---|---|
| **Course** | Cybersecurity – Spring 2027 · Anáhuac Mayab University |
| **Week / CEH module(s)** | Week 1 · Module 02 Footprinting and Reconnaissance |
| **Type** | Individual · take-home |
| **Estimated time** | 3–4 hours, including the report |
| **Points** | 100 · counts toward Midterm I |
| **Due** | See Brightspace. No late submissions. |
| **Environment** | Your semester lab environment ([Create/Update your Lab Environment](../../lab_environment/README.md)) |

> **Passive only.** In this lab you never touch a target's systems. You read what the world already published about an organization: registries, DNS, certificate logs and web archives. That is called *passive reconnaissance*, and it is where every real engagement starts.

---

## 0. Grading Rubric

> Read this first: it is exactly how your report will be graded.

| # | Criterion | Points | Full credit | Partial credit | No credit |
|---|---|---|---|---|---|
| A | **Tokens T1–T4** | 20 | 5 points per token: valid, and shown in your session log | Each valid token earns 5 | Missing, invalid, or not shown in a log |
| B | **Task evidence** (the tables in Parts A–D) | 25 | Every table filled with correct values, each with the command that produced it; the 2 portal screenshots present | −1 per missing or wrong row | Tables missing |
| C | **Analysis questions** (3 × 5) | 15 | Explains *why*, compares, and cites your own evidence | Correct but only describes *what* you found | Missing, wrong, or generic |
| D | **Evidence quality** | 10 | Session log(s) cover all your work; the 2 screenshots are readable; your prompt shows your student ID | Something missing or unreadable | No session log |
| E | **Personal Take Away** | 10 | Specific, makes a real connection, asks a real question | Generic or vague | Missing |
| F | **Report quality** | 5 | Follows the template; Markdown renders; images load | Minor format problems | Not following the template |
| G | **Lab Feedback** | 5 | All five questions answered honestly (criticism earns full points) | — | Blank or one-word answers |
| H | **Critique the AI** | 10 | Two real mistakes or missing countermeasures found in the AI's answer; one proved with a command and its output from your lab; AI-use note honest and specific | Only one mistake, or none proved | Missing |
| | **Total** | **100** | | | |

**Integrity rules (every lab)**
- A token counts **only if your session log shows how you obtained it**.
- **No valid token, no points:** if your report contains **no valid token at all**, the whole lab scores **0**, whatever the rest of the report contains.
- A token that belongs to another student scores **0 for the whole lab** for everyone involved, and the case goes through the university's academic integrity process.
- Only **Markdown** reports are accepted. No late work, no re-submissions.
- Your score is capped at 100.

---

## 1. Mission Briefing

Back at **Balam Security**, your team lead has a rule: *"Never start an engagement by attacking. Start by reading."*

Before you touch anything of **Sacbé Logistics**, you will practice on a real, public organization: **Universidad Anáhuac Mérida** (the campus website, `merida.anahuac.mx`). Everything you will use about it is already public and is served by third parties, never by the university's own servers. Then you will repeat the same craft on Sacbé, where the client has asked a simple question:

> *"What can a stranger learn about our company from the outside, without ever touching our systems?"*

The answer is usually: **a lot more than the company thinks**. Your job is to build, from public sources only, a picture of who owns the domain, where it lives, who handles its email, and what clues it leaves behind.

*(Sacbé Logistics and Balam Security are fictional organizations created for this course. Universidad Anáhuac Mérida is real: treat it with respect.)*

## 2. Rules of Engagement

| Scope | What you may do |
|---|---|
| **Practice target:** the registered domain `anahuac.mx` and the host `merida.anahuac.mx` | **Passive research only**, with the sources listed in this sheet: WHOIS, public DNS lookups through a public resolver, certificate-transparency logs, web archives, and the Netcraft and DNSdumpster websites. |
| **Client:** the Sacbé hosts in your lab environment | Everything in this sheet, as in the Lab 0 ROE. |

**Prohibited against the real domain** (a breach makes your whole lab score 0):
- No port scans, no vulnerability scans, no brute force of host names, no zone-transfer attempts, no login attempts, and no running tools such as `nmap`, `nikto`, `dnsrecon`, `gobuster` or `wafw00f` against it.
- No collecting information about **people**: names, email addresses, phone numbers, social-media profiles. If a record shows a person's name, write "a person's name" in your report. Never copy it.
- Do not send anything to `merida.anahuac.mx` other than what a normal visitor's browser would.

> 🎩 **Ethical hacking reminder.** Public does not mean "free to use for anything". Passive reconnaissance is legal because it does not interact with the target and uses data its owner published, but even then professionals limit what they collect about individuals. In Mexico, the *Ley Federal de Protección de Datos Personales en Posesión de los Particulares* protects personal data. The ROE decides what you may do, not what a tool *can* do.

## 3. Learning Objectives

| Bloom level | Objective |
|---|---|
| Remember | Name the main DNS record types (A, CNAME, NS, MX, TXT) and the fields of a WHOIS record |
| Understand | Explain what each public source (WHOIS, DNS, certificate logs, web archives) reveals and who publishes it |
| Apply | Use `whois`, `dig`, `curl`, `jq` and `subfinder` to collect public information about a domain |
| Apply | Record your work with `script` and write a professional report in Markdown |
| **Analyze** | Compare the visible footprint of two organizations, and judge which public clues matter to an attacker and why |

## 4. Before You Start

1. Update your files and **deploy this lab on your host computer** (the one that runs VirtualBox, *not* inside Kali). `git pull` brings the lab's files; the key is posted on Brightspace:
   ```bash
   cd ~/infosec && git pull
   cd lab_environment
   ./lab deploy lab01        # asks for the Lab 01 key (hidden as you type)
   ```
2. In Kali, check that everything is green: `labctl check`
3. Part A to C need **internet access from Kali**. Its first network card (the Vagrant NAT network) gives it to you. Run these three tests; each one checks a different thing that the lab needs:
   ```bash
   curl -sI --max-time 10 https://example.com | head -1                        # web (HTTPS)
   dig @1.1.1.1 +short +time=3 +tries=1 NS anahuac.mx | head -2                # public DNS resolver
   timeout 6 bash -c 'echo > /dev/tcp/whois.mx/43' && echo "43 open" || echo "43 BLOCKED"   # WHOIS port
   ```
   You should see `HTTP/2 200`, two name servers and `43 open`. If one fails:
   - **`43 BLOCKED`**: many campus, hotel and home networks block outbound port 43. Try another network (for example your phone's hotspot). Do not skip Part A; the `.mx` registry has no web-based alternative for this lab, so if no network works, tell me and I will give you a saved copy of the record to analyze.
   - **No answer on any test**: open a browser in Kali. A Wi-Fi sign-in page ("captive portal") blocks everything until you log in. Still stuck? Message me with the output of `ip -br addr` and `ip route`.
   - Not sure whether this lab's own services are fine? `labctl check` tests those, separately from the internet.
4. Open a terminal in Kali and **start recording** (new to `script`? Read [Appendix A](#appendix-a--how-to-record-your-terminal-with-script)):
   ```bash
   git -C ~/infosec pull || git clone https://github.com/UAMayab/infosec.git ~/infosec    # update Kali's copy of the course files
   mkdir -p ~/lab01/images && cd ~/lab01
   cp ~/infosec/labs/lab01/report_template.md report.md
   script --log-timing lab01-1.timing lab01-1.log
   ```

## 5. Tasks

### Part A — Who owns the domain? (WHOIS)

#### 📘 Background — WHOIS
Every domain name is **registered** with a *registrar* (a company that sells domains), which records it in a *registry* (the organization that runs a whole top-level domain: `.mx`, `.com`…). The registry keeps a public record of **who registered it, when, and which name servers answer for it**. The old protocol for reading it is **WHOIS**, on **TCP port 43**.

```bash
whois example.mx            # ask the right server automatically
whois -h whois.example.net example.mx      # -h: ask a specific server (you will need this in Part D)
```
You can only ask about the **registered** domain (`example.mx`), not about a host inside it (`www.example.mx`): the registry does not know hosts.

How to read a record (an invented one, not from this lab):
```text
Domain Name:       ejemplo.mx                     ← what is registered
Created On:        2014-03-02                     ← how long it has existed
Expiration Date:   2027-03-02                     ← a lapsed domain can be hijacked
Registrar:         Registrador Ejemplo S.A.       ← the company that sells it
Registrant:                                       ← who owns it (a company? a person? "privacy service"?)
   Name:           Ejemplo Servicios S.A. de C.V.
Administrative Contact: / Technical Contact:     ← people or roles to reach
Name Servers:                                     ← WHO ANSWERS the domain's DNS
   DNS:            ns1.ejemplo.net
DNSSEC DS Records: ...                            ← present = the zone is cryptographically signed
```
**Why attackers care:** contacts and name servers show who to impersonate or where the DNS lives. **Why defenders care:** the same record is how you notice a domain about to expire or a hijack. Many owners hide personal details with a *privacy service*.

**Task A (practice target).** In your recording run `whois anahuac.mx` and fill the table in your report: registrar, creation date, expiry date, who the registrant is (organization or person), the name-server host names, and whether DNSSEC records are present. For the contacts, write only **which roles exist** (registrant, administrative, technical, billing) and whether they are organizations or people. **Do not copy any person's name.**

Then try `whois merida.anahuac.mx` and write one sentence in your report explaining the answer you get and why it makes sense, using the Background above.

### Part B — DNS as a map

#### 📘 Background — DNS records and `dig`
**DNS** (the Domain Name System, port 53) is the internet's phone book: it turns names into addresses, and also publishes who handles a domain's mail and which services it uses. Each fact is a *record*:

| Type | Meaning | Example |
|---|---|---|
| **A** | name → IPv4 address | `www  A  203.0.113.1` |
| **CNAME** | name is an *alias* of another name | `blog  CNAME  host.provider.example.` |
| **NS** | who answers for the domain | `NS  ns1.example.net.` |
| **MX** | where email for the domain goes (lower number = preferred) | `MX  10 mail.example.net.` |
| **TXT** | free text; used for email policy and for "domain verification" by online services | `TXT "v=spf1 ... -all"` |
| **PTR** | address → name (reverse lookup) | `1.113.0.203.in-addr.arpa  PTR  ns1.…` |

`dig` asks DNS questions and shows the full answer:
```bash
dig NS example.mx               # question: which servers answer for example.mx?
dig +short MX example.mx        # +short: only the answers
dig @1.1.1.1 TXT example.mx     # @server: ask THAT server instead of the default one
dig +noall +answer www.example.mx   # only the ANSWER section
```
```text
;; ANSWER SECTION:
www.example.mx.   3600  IN  CNAME  site.cdn-provider.example.     ← an alias: the site is hosted by someone else
site.cdn-provider.example. 300 IN A 192.0.2.10                    ← the final address
          └ TTL: seconds the answer may be cached          └ IN = Internet class
```
Two things to learn from records, **a CNAME chain** (it shows which company *hosts* a service) and **TXT records** (they show which online services the organization uses, because services ask you to publish a verification text).

**Email policy in two records.** **SPF** (a TXT starting `v=spf1`) lists the servers allowed to send mail *for* the domain; its ending says what to do with the rest: `-all` reject, `~all` "soft fail", `?all` neutral. **DMARC** (a TXT at `_dmarc.<domain>`) tells receivers what to do with mail that fails the checks: `p=none` only report, `p=quarantine` put it in spam, `p=reject` refuse it. Both exist to stop someone sending forged mail *as* the organization.

> ⚠️ **Your Kali's default DNS server is your lab's.** It only knows `sacbe.lab`. For real internet names, ask a public resolver explicitly with `@1.1.1.1`, otherwise `dig` prints nothing.

**Task B (practice target).** Using `dig @1.1.1.1`:
1. Follow the answer for `merida.anahuac.mx` (`dig +noall +answer @1.1.1.1 merida.anahuac.mx`). Write the CNAME chain, and say **which kind of company hosts the campus website**.
2. Name servers of `anahuac.mx`: who provides the university's DNS?
3. MX of `anahuac.mx`: who handles its email?
4. The SPF record of `anahuac.mx` (a TXT record): list the **services** it authorizes (the `include:` names), and how it ends.
5. DMARC of `anahuac.mx`: which policy?
6. Look at the other TXT records of `anahuac.mx`. **Do not copy their long values.** List which online services they hint at.

### Part C — More public sources

#### 📘 Background — Certificate transparency, web archives and portals
- **Certificate Transparency (CT).** Every time a certificate authority issues an HTTPS certificate for a name, it must publish it in a public log. The site **crt.sh** lets anyone search those logs, so it lists **host names that have ever had a certificate**, even ones that are not linked anywhere. It has a JSON interface, which `curl` fetches and **`jq`** (a JSON filter) reads:
  ```bash
  curl -s "https://crt.sh/?q=%25.example.mx&output=json" > ct.json     # %25 is "%", a wildcard
  jq length ct.json                                  # how many certificates
  jq -r '.[].name_value' ct.json | sort -u           # the distinct names
  jq -r '.[] | [.not_before, .name_value] | @tsv' ct.json | sort | head -3   # when the first ones were issued
  ```
  crt.sh is a free service and sometimes slow or empty: if it fails, wait a minute and retry.
- **Web archives.** The Internet Archive's Wayback Machine stores copies of sites over time. Its public API says whether (and when) a copy exists: `curl -s "http://archive.org/wayback/available?url=example.mx"`.
- **`subfinder`** asks many public sources (CT logs, search engines, DNS databases) for the sub-domains of a domain **without touching it**. Use it in *passive* mode only: `subfinder -d example.mx -silent`. Many of its sources need a free API key; without keys, it finds less.
- **Portals.** **Netcraft** (a site-report service) and **DNSdumpster** (a DNS-recon website) publish what they have measured about a site. They are web pages: you will open each once in Kali's Firefox, for comparison.

**Task C (practice target).**
1. With `curl` + `jq`, query crt.sh for `%.merida.anahuac.mx`. Report: number of certificates, the **distinct names**, and the dates of the oldest and newest certificate. (If you get nothing, wait and retry up to 3 times, and write down that you needed to.)
2. Run `subfinder -d merida.anahuac.mx -silent`. Report what it returns, and say in one sentence why it may return little for this domain.
3. Ask the Wayback API about `merida.anahuac.mx`. Report whether a copy exists and the date of the closest one.
4. In Firefox open the Netcraft site report for `merida.anahuac.mx` (`https://sitereport.netcraft.com`) and DNSdumpster (`https://dnsdumpster.com`), search for the campus domain, and take 📸 **Screenshot 1** (Netcraft) and 📸 **Screenshot 2** (DNSdumpster). Save them as `images/01-netcraft.png` and `images/02-dnsdumpster.png`. Then fill a comparison table: for each of the two portals, what it showed **that your command-line work did not**, and what your commands showed that it did not.

### Part D — The same craft on Sacbé (Tokens T1–T4)

#### 📘 Background — Sacbé's own public records
Sacbé runs its own WHOIS server inside your lab, with the records a registry would hold. You ask it with `-h`:
```bash
whois -h whois.sacbe.lab sacbe.lab               # the DOMAIN record
whois -h whois.sacbe.lab 203.0.113.0/24          # the NETBLOCK record
```
A **netblock** is a range of IP addresses that an organization was given. Its record says **who is responsible for those addresses** (the *network's* owner, not the *domain's*), and it is the way to find out what else lives next to a target. Domains answer "who owns the name?", netblocks answer "who owns the addresses?".

**Reverse DNS** (PTR records) goes from an address back to a name: `dig -x 203.0.113.1`. Careless operators leave PTR records for hosts that no longer exist.

Sacbé's DNS server is `ns1.sacbe.lab` and your Kali already asks it for `sacbe.lab` names, so here you can use plain `dig` without `@server`. Everything in this part is a **read-only question** to servers the ROE allows.

**Task D.** Collect, **one command each**, and write them in your report:
1. 🔑 **Token T1:** the WHOIS record of the *domain* `sacbe.lab`. Also note registrar, creation and expiry dates, the contact roles, the name servers listed (do they all resolve?).
2. 🔑 **Token T2:** the WHOIS record of the *netblock* `203.0.113.0/24`. Who is the responsible organization and what is the address range?
3. 🔑 **Token T3:** a TXT record at the top of the domain (`dig TXT sacbe.lab`) that carries a "verification" text. In the same answer, read the **SPF** record: which servers may send mail, and how does it end?
4. 🔑 **Token T4:** the DMARC record (`_dmarc.sacbe.lab`). What policy is set?
5. MX record of `sacbe.lab`, and where does that host point?
6. `careers.sacbe.lab` and `status.sacbe.lab`: what kind of records are they and what do they reveal?
7. Reverse DNS for `203.0.113.1` and for `203.0.113.5`. For each name you get, does the name resolve back to an address (`dig +short <name>`)?

Done? Type `exit` to stop your `script` recording.

## 6. Analysis Questions

Answer in your own words, and **support each answer with evidence from your own work** (a section, a log line or a screenshot).

1. **Two footprints.** Compare what an outsider can learn about the campus website and about Sacbé from the public sources you used. Which organization shows the smaller attack surface, and **why**? If you had to pick one *first* target to test (with permission) at each, what would you pick and why?
2. **Email trust.** Compare the SPF and DMARC settings of `anahuac.mx` and `sacbe.lab`. What could an attacker do with each configuration, and what would you recommend to each organization?
3. **Sources compared.** Which source gave you a fact that no other source gave? Which of your findings could be **stale or wrong** (look at the records Sacbé published), and what does stale data tell an attacker, and a defender?

## 7. Submission

Fill in `~/lab01/report.md` (copied from [report_template.md](report_template.md)), then package everything:

```
lab01_<studentID>/
├── report.md
├── images/
│   ├── 01-netcraft.png
│   └── 02-dnsdumpster.png
├── lab01-1.log        ← plus lab01-2.log/.timing, etc. if you recorded more than once
└── lab01-1.timing
```

```bash
cd ~ && cp -r lab01 lab01_<studentID> && zip -r lab01_<studentID>.zip lab01_<studentID>
```
Upload `lab01_<studentID>.zip` to the **Lab 01** assignment on Brightspace, from Firefox inside Kali.

**Checklist before you upload**
- [ ] Tokens T1–T4 are in the report, and each one appears in a session log
- [ ] The Part A–D tables are complete, and **no person's name, email or phone** is in the report
- [ ] The 2 screenshots display in the preview (Appendix B)
- [ ] Personal Take Away, Lab Feedback, Critique the AI and AI-use note are filled in
- [ ] Integrity statement signed

---

## Appendix A — How to record your terminal with `script`

`script` records **everything** that appears in your terminal into a file (`.log`). The `.timing` file lets you, or your professor, **replay** the session like a video. It is your proof of work: tokens that don't appear in a log don't count.

| To | Command |
|---|---|
| **Start** a recording | `script --log-timing lab01-1.timing lab01-1.log` |
| **Stop** it | `exit` (or `Ctrl-D`). You'll see `Script done.` |
| **Continue another day** | start a **new numbered pair**: `script --log-timing lab01-2.timing lab01-2.log` |
| **Read** a log | `less -R lab01-1.log` (`q` to quit) |
| **Replay** a session | `scriptreplay --log-timing lab01-1.timing lab01-1.log` |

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
| Image | `![Netcraft report for the campus site](images/01-netcraft.png)` |
| Table | `\| col \| col \|` rows, with a `\|---\|---\|` line under the header |

**Screenshots vs. text:** paste **terminal output as text** in fenced code blocks, because it can be read and searched. Use **screenshots** for graphical views (browser, Wireshark) and wherever the lab asks for one.
- Take one on the Kali desktop with `xfce4-screenshooter -r -s ~/lab01/images/` (select a region) or the **Print Screen** key.
- Name files in order: `01-netcraft.png`, `02-dnsdumpster.png`.
- Always link images with a **relative path** (`images/…`), never `/home/kali/…`.

**Preview before submitting** (inside Kali):
```bash
cd ~/lab01 && pandoc report.md -s --metadata title="Lab 01" -o preview.html && firefox preview.html
```
If an image doesn't show in the preview, its link is wrong.
