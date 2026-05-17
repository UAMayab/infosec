# Universidad Anahuac Mayab
## Cybersecurity — Summer 2026
### Midterm Exam — Operation IRON CURTAIN
#### Intrusion Detection Systems with Snort

---

- **Format:** Take-home, Markdown deliverable
- **Teams:** Pairs of two (2) students max — solo allowed
- **Launch:** Thursday, June 18, 2026 (Week 3)
- **Due:** Monday, June 22, 2026 — 23:59
- **Weight:** 25% of final grade
- **Oral defense:** Tuesday, June 23 — 10 min per student/team

---

## Legal Disclaimer

```
╔══════════════════════════════════════════════════════════════════════════╗
║                        LEGAL DISCLAIMER                                  ║
║                   FOR EDUCATIONAL PURPOSES ONLY                          ║
╠══════════════════════════════════════════════════════════════════════════╣
║                                                                          ║
║  All activities described in this exam are conducted EXCLUSIVELY for     ║
║  academic and educational purposes in a controlled lab environment.      ║
║                                                                          ║
║  Techniques demonstrated here must NEVER be applied to systems you do    ║
║  not own or lack explicit written authorization to test.                 ║
║                                                                          ║
║  This exam promotes the ethical application of cybersecurity skills.     ║
║  By beginning this exam, you acknowledge that you have read,             ║
║  understood, and agree to operate under these terms.                     ║
║                                                                          ║
╚══════════════════════════════════════════════════════════════════════════╝
```

---

## The Briefing — Operation IRON CURTAIN

*[Read this. It sets the stage and ties into your final exam in Week 5.]*

---

03:14 AM. A priority message routes through your CipherWatch handler.

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  CIPHERWATCH INTELLIGENCE — TLP:AMBER — INTERNAL CHANNEL
  TO   : Analyst Cell 7
  FROM : OPS DIRECTOR
  RE   : Operation IRON CURTAIN — Pre-Engagement Detection (AEGIS)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  AEGIS Energy Authority has retained us — quietly — to deploy a
  Snort sensor inside their field-tech segment. They've been seeing
  anomalous external probes over the last 72 hours: port sweeps,
  banner grabs, web scans. No active intrusion confirmed yet, but
  the pattern matches the early kill-chain phase of the actor we
  are now tracking as NIGHTCRAWLER.

  Right now AEGIS has zero visibility. No NIDS, no centralized
  alerting, just whatever shows up in nginx and FTP logs after the
  fact. They are flying blind.

  Your team has been deployed. You have:
    - A Snort 2.9 sensor on Ubuntu (already installed, untuned)
    - Network position between the recon traffic and the asset
    - Full access to write detection rules and tune configuration

  Your mission:

    1. Map the network. Identify your monitoring vantage point.
    2. Stand up Snort properly — interfaces, HOME_NET, alert format.
    3. Arm it with community rules AND your own custom detections.
    4. Replay NIGHTCRAWLER's recon TTPs against the field portal
       and prove your sensor catches the activity.
    5. Deliver a Threat Detection Report with evidence.

  When the NIGHTCRAWLER engagement spins up in Week 5, the same
  TTPs you're detecting today will be the techniques you replay
  on the offensive side. This midterm is the Blue Team mirror of
  your Final Exam.

  Make the rules count. The grid is watching.

  — OPS DIRECTOR, CipherWatch Intelligence

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Mission Overview

You and your partner are deployed as the SOC sensor team. Your job is to **put eyes on the wire** — configure Snort IDS to monitor traffic, load community detection rules, write original detection rules targeting NIGHTCRAWLER's reconnaissance TTPs, and then prove the system works by replaying those attacks and capturing the alerts.

This exam is hands-on and evidence-driven. Terminal output is your proof of work. A finding that isn't documented didn't happen.

Think like a defender. Build your sensor. Watch the wire. Catch the threat.

---

## Grading Summary

| Part | Topic | Points |
|---|---|---|
| 1 | Installation & Verification | 20 |
| 2 | Snort Rule Syntax & Custom Rules | 25 |
| 3 | Configuration & Community Rules | 20 |
| 4 | Detection Demonstration | 30 |
| 5 | Analysis & Reflection | 5 |
| 6 | Lab Feedback (guaranteed bonus) | +5 |
| **TOTAL** | | **100 + 5** |

---

## ⚠ Anti-Bypass Policy

Snort can only catch what flows past it. Do not edit `snort.alert` by hand, do not fabricate alert entries, and do not run attacks from inside the `snort-ids` VM to "make alerts appear." Your sensor must be observing the **recon-node → aegis-field-portal** traffic in real time. The rubric flags fabricated alert output and the oral defense will verify your alerts came from a real Snort run on the right interface.

---

## Lab Environment

You are provided with **three virtual machines**:

| VM | OS | Hostname | Role |
|---|---|---|---|
| `snort-ids` | Ubuntu 22.04 | `aegis-ids` | Your SOC sensor — Snort runs here |
| `target` | Alpine 3.19 | `aegis-field-portal` | The AEGIS field asset under attack |
| `attacker` | Alpine 3.19 | `recon-node` | Simulated NIGHTCRAWLER recon vantage |

### Starting the Lab

```bash
# From the exam directory (where the Vagrantfile lives)
cd summer2026/exams/midterm/
vagrant up

# Wait for all three VMs to provision, then access them:
vagrant ssh snort-ids
vagrant ssh attacker
vagrant ssh target
```

> **Important:** The `snort-ids` VM sits at the boundary between the recon segment and the field segment. Part of your mission is to understand this topology by exploring the network yourself. Use `ip addr show`, `ip route show`, and `ping` to map the environment before touching Snort.

### Useful Vagrant Commands

```bash
vagrant status            # Check which VMs are running
vagrant halt              # Shut down all VMs
vagrant reload            # Restart all VMs
vagrant ssh <vm-name>     # SSH into a specific VM
```

---

## Part 1: Installation & Verification — (20 pts)

### 1.1 Understand Your Network Topology (5 pts)

Before configuring anything, map your environment. On **each** VM, run:

```bash
ip addr show        # List all interfaces and IP addresses
ip route show       # Show routing table
hostname            # Confirm the VM identity
```

Also run a connectivity test from `recon-node` to `aegis-field-portal`:

```bash
ping -c 3 <field_portal_ip>
```

In your submission: document the IP addresses on each VM, identify which interface on `aegis-ids` faces the recon segment, and include a self-drawn ASCII diagram of the network topology.

---

### 1.2 Verify Snort Installation (10 pts)

Snort 2.9.x is pre-installed on the `aegis-ids` VM. Confirm version and validate the default config:

```bash
snort --version
sudo snort -T -c /etc/snort/snort.conf
```

You should see at the end:

```
Snort successfully validated the configuration!
```

Fix any errors before proceeding. Include both command outputs in your submission.

---

### 1.3 Identify the Monitoring Interface (5 pts)

Snort needs to be told which network interface to listen on. Based on the topology you mapped in 1.1, identify the correct interface on `aegis-ids` — the one facing the recon segment where traffic between recon-node and the field portal will flow.

```bash
ip link show
sudo tcpdump -i <interface> -c 10
```

Document:
- The interface name you will use for Snort
- Why you chose this interface (not the management/NAT interface)
- Sample `tcpdump` output confirming traffic is visible

---

## Part 2: Snort Rule Syntax & Custom Rules — (25 pts)

### 2.1 Introduction to Snort Rule Syntax

Every Snort rule has two parts: a **header** and an **options block**. Together they answer: *what to match* (header) and *what to do / what to look for* (options).

```
action  protocol  src_ip  src_port  direction  dst_ip  dst_port  (option:value; ...)
```

---

#### Rule Header

**Actions**

| Action | Effect |
|---|---|
| `alert` | Generate an alert and log the packet |
| `log` | Log the packet without alerting |
| `pass` | Ignore the packet |
| `drop` | Block and log (IPS mode only) |
| `reject` | Block, log, and send a TCP reset / ICMP unreachable |

In NIDS (passive monitoring) mode you will almost always use `alert`.

**Protocols**

```
tcp   udp   icmp   ip
```

**Source and Destination IP Addresses**

```
any              →  Match any IP address
192.168.1.0/24   →  Match a specific subnet
!192.168.1.0/24  →  Match anything EXCEPT this subnet
$HOME_NET        →  Snort variable — your protected network(s)
$EXTERNAL_NET    →  Snort variable — everything outside HOME_NET
```

**Ports**

```
any          →  Match any port
80           →  Match port 80 only
1:1024       →  Match ports 1 through 1024 (inclusive)
[80,443,8080]→  Match a list of ports
```

**Direction Operator**

```
->    →  Unidirectional: src → dst
<>    →  Bidirectional: match traffic in either direction
```

---

#### Rule Options (the Body)

**`msg`** — Alert message displayed in the log. Always the first option.

```
msg:"Descriptive alert message here";
```

**`content`** — Match a literal string in the packet payload.

```
content:"GET";           # Case-sensitive match
content:"get";nocase;    # Case-insensitive match
content:"|0d 0a|";       # Match CRLF (hex notation)
```

**`nocase`** — Makes the preceding `content` keyword case-insensitive.

**`flow`** — Specifies the direction of traffic relative to a TCP session.

| Value | Meaning |
|---|---|
| `to_server` | Traffic flowing from client to server |
| `to_client` | Traffic flowing from server to client |
| `established` | Match only on fully established TCP connections |
| `stateless` | Match regardless of connection state |

Common combination: `flow:to_server,established;`

**`sid`** — Unique Snort rule ID. SIDs 1,000,000+ are for custom rules.

**`rev`** — Rule revision number.

---

#### Example Rules

**Example A — Detect a Telnet login prompt**

```
alert tcp any any -> $HOME_NET 23 (msg:"Telnet Login Prompt Detected"; flow:to_client,established; content:"login:"; nocase; sid:9000001; rev:1;)
```

**Example B — Detect any ICMP echo request (ping)**

```
alert icmp any any -> $HOME_NET any (msg:"ICMP Echo Request to Protected Network"; itype:8; sid:9000002; rev:1;)
```

**Example C — Minimal TCP rule (no content match)**

```
alert tcp any any -> $HOME_NET 22 (msg:"SSH Connection Attempt Detected"; flow:to_server; sid:9000003; rev:1;)
```

> **Key insight:** In real-world detection engineering, the `content` keyword is your most powerful tool — it lets you fingerprint specific protocols, commands, and attack signatures by the exact strings they put on the wire.

---

### 2.2 Write Your Own Rules (25 pts)

The `aegis-field-portal` VM runs the following services:

| Service | Port |
|---|---|
| HTTP | 80 |
| FTP | 21 |
| SSH | 22 |

Using **only the syntax introduced in Section 2.1**, write **two original Snort rules** that detect suspicious or security-relevant activity on this host. Your rules must:

- Use the `alert` action
- Target `tcp` protocol
- Include `msg`, `content`, `nocase`, `flow`, `sid`, and `rev`
- Use `sid:1000001` and `sid:1000002`
- Be original — do not copy community rules or adapt the examples above

Place both rules in `/etc/snort/rules/local.rules` on `aegis-ids`:

```bash
sudo nano /etc/snort/rules/local.rules
```

Then register the file in `snort.conf`:

```bash
# Add this line to /etc/snort/snort.conf
include $RULE_PATH/local.rules
```

Verify both rules load without errors:

```bash
sudo snort -T -c /etc/snort/snort.conf
```

**In your submission, for each rule provide:**
1. The complete rule (code block)
2. A one-paragraph explanation: what it detects, why this network event matters, and what an attacker doing this implies
3. Evidence that the rule triggered (you will generate this in Part 4)

> **Hint about the threat actor:** Your CipherWatch threat-intel team has profiled NIGHTCRAWLER's early-stage TTPs. The actor consistently uses automated tools whose default fingerprints (User-Agent strings, default protocol commands) appear in plaintext on the wire. Your rules should target *content the attacker is highly likely to leak in plaintext during reconnaissance*. That is all the hint you get.

---

## Part 3: Configuration & Community Rules — (20 pts)

### 3.1 Configure snort.conf (10 pts)

The main Snort configuration file lives at `/etc/snort/snort.conf`. You need to make four changes:

**a) Set `HOME_NET`** to the field segment CIDR:

```
ipvar HOME_NET <field_network_cidr>
```

**b) Confirm `RULE_PATH`**:

```
var RULE_PATH /etc/snort/rules
```

**c) Configure full alert output**:

```
output alert_full: snort.alert
```

**d) Include your local rules**:

```
include $RULE_PATH/local.rules
```

Include the relevant excerpt from your `snort.conf` showing each of these four settings.

---

### 3.2 Download & Install Community Rules (5 pts)

Snort Community Rules are free to download. They cover thousands of known attack signatures.

```bash
cd /tmp
wget https://www.snort.org/downloads/community/community-rules.tar.gz
tar -xzf community-rules.tar.gz
sudo cp community-rules/community.rules /etc/snort/rules/
```

Add the community rules to `snort.conf`:

```
include $RULE_PATH/community.rules
```

Document the commands you ran and the output of `ls /etc/snort/rules/` after copying.

---

### 3.3 Verify Full Configuration Loads (5 pts)

```bash
sudo snort -T -c /etc/snort/snort.conf
```

Look for the rule-count summary at the end:

```
+++++++++++++++++++++++++++++++++++++++++++++++++++
   <N> Snort rules read
      <N> detection rules
Snort successfully validated the configuration!
```

Paste the full test output (or at minimum the summary lines).

---

## Part 4: Detection Demonstration — (30 pts)

In this section you will launch controlled attacks from `recon-node` and prove that Snort catches them. All attacks target `aegis-field-portal`.

> **Before you start:** Open two terminal windows on `aegis-ids`.
> - **Terminal 1:** Run Snort (stays open)
> - **Terminal 2:** Watch the alert log in real time

**Terminal 1 — Start Snort:**

```bash
sudo snort -i <interface> -c /etc/snort/snort.conf -A full -l /var/log/snort/
```

**Terminal 2 — Watch alerts live:**

```bash
sudo tail -f /var/log/snort/snort.alert
```

Leave both terminals running throughout all four attacks.

---

### 4.1 Attack 1 — nmap Reconnaissance (8 pts)
*MITRE ATT&CK reference: T1595 — Active Scanning*

From `recon-node`:

```bash
sudo nmap -sS <field_portal_ip>    # SYN scan
sudo nmap -sV <field_portal_ip>    # service version detection
sudo nmap -O  <field_portal_ip>    # OS fingerprinting
sudo nmap -sN <field_portal_ip>    # NULL scan
```

Review alerts:

```bash
sudo cat /var/log/snort/snort.alert | grep -A 5 "nmap\|scan\|portscan" -i | head -60
```

In your submission:
- The exact commands you ran (with target IP filled in)
- Relevant Snort alert entries for this attack
- Which scan types generated alerts and which (if any) did not

---

### 4.2 Attack 2 — hping3 Packet Flood (8 pts)
*MITRE ATT&CK reference: T1498 — Network Denial of Service*

```bash
sudo hping3 -S -p 80 --flood -c 100 <field_portal_ip>   # SYN flood (100 pkt)
sudo hping3 --icmp --flood -c 100 <field_portal_ip>     # ICMP flood (100 pkt)
```

> Do not remove the `-c 100` limit. This is a controlled test, not a real DoS.

Review alerts:

```bash
sudo cat /var/log/snort/snort.alert | grep -A 5 "flood\|icmp\|SYN" -i | head -60
```

---

### 4.3 Attack 3 — Web Application Scanner (9 pts)
*MITRE ATT&CK reference: T1595.002 — Vulnerability Scanning*

```bash
nikto -h <field_portal_ip> -p 80
```

While it runs, watch the Snort terminal — you should see alerts firing in real time.

```bash
sudo cat /var/log/snort/snort.alert | head -100
```

In your submission:
- Nikto command and a summary of its findings
- Snort alert entries for the web scan
- **Did your custom rules from Part 2 fire during this attack?** Provide evidence.

---

### 4.4 FTP Interaction (5 pts)
*MITRE ATT&CK reference: T1133 — External Remote Services*

From `recon-node` (Alpine ships `lftp` instead of the classic `ftp` client):

```bash
lftp -u anonymous,test -e "ls; pwd; quit" 192.168.50.20

# Or interactively:
lftp 192.168.50.20
lftp 192.168.50.20:~> user anonymous test
lftp 192.168.50.20:~> ls
lftp 192.168.50.20:~> quit
```

Review alerts:

```bash
sudo cat /var/log/snort/snort.alert | grep -i "ftp" -A 5 | head -40
```

In your submission:
- Confirm the FTP connection was established (paste terminal output)
- Snort alert entries related to this FTP session
- **Did your custom rules capture this activity?**

---

### 4.5 Full Alert Log Excerpt

```bash
sudo cp /var/log/snort/snort.alert /home/vagrant/snort_full_alerts.txt
cat /home/vagrant/snort_full_alerts.txt
```

Include a minimum of 30 alert entries in your submission.

---

## Part 5: Analysis & Reflection — (5 pts)

Write a structured analysis addressing all four points. Minimum 300 words total.

**1. Detection Coverage** — Table per attack:

| Attack | Detected? | Rule Source | Alert Message |
|---|---|---|---|
| nmap SYN scan | | Community / Custom / None | |
| ... | | | |

**2. Blind Spots** — What did Snort miss and why?

**3. IDS vs. IPS** — Operational difference, deployment scenarios.

**4. SOC Recommendations** — Memo to the AEGIS SOC team. 3–5 bullets on what they should do next based on what you saw.

---

## Part 6: Lab Feedback (+5 pts — guaranteed)

This section earns you 5 bonus points for honest completion. The goal is to surface bugs and pacing issues that students often experience but never report.

**Negative or critical feedback still earns full credit.** Be direct.

### 6.1 Did anything in the lab not work as expected?
*(Bugs, broken commands, packages that wouldn't install, VMs that wouldn't provision, instructions that were unclear, network behavior that was confusing. Be specific — paste the error you saw.)*

### 6.2 What was the hardest part — and was it the *intended* difficulty?

### 6.3 What was the most useful tool or concept you learned?

### 6.4 If you could change ONE thing about this exam, what would it be?

### 6.5 How many hours did you actually spend on this exam?

---

## A Note on Snort 3

This exam uses **Snort 2.9.x**, the most widely documented and deployed major version.

**Snort 3** (Snort++) is the current generation: Lua-based config, multi-threaded, plugin-based ("inspectors"). The detection fundamentals — rule structure, content matching, alert logic — transfer directly. Official docs: <https://www.snort.org>

---

## Submission Requirements

Submit a **single Markdown file** named:

```
ironcurtain_[lastname1]_[lastname2].md
```

Use the provided `submission_template.md` as your starting structure. Your document must contain:

- [ ] Cover section with team names and student IDs
- [ ] Part 1: Topology diagram + interface identification + version output
- [ ] Part 2: Both custom rules + explanations
- [ ] Part 3: snort.conf excerpts + community rules install + validation
- [ ] Part 4: All attack commands + Snort alert output
- [ ] Part 4.5: Full alert log excerpt (≥ 30 entries)
- [ ] Part 5: Analysis table + reflection (≥ 300 words)
- [ ] Part 6: Lab feedback (5 questions answered honestly)

> All terminal output must be in fenced code blocks. Rules in Snort rule syntax code blocks. No screenshots — paste terminal output as text.

---

## Pro Tips from the Field

1. **Run `snort -T` obsessively.** Validate every time you edit config or rules. A syntax error kills the entire process silently.

2. **Know your interfaces.** On Ubuntu 22.04: `enp0s3` is usually NAT (management), `enp0s8` and `enp0s9` are your private networks. Running Snort on the wrong interface = zero alerts.

3. **`HOME_NET` matters.** If wrong, direction-based rules (`-> $HOME_NET`) won't match.

4. **`tail -f` is your friend.** Watching alerts stream live as you attack is far more instructive than post-hoc review.

5. **Reachability first.** No alerts at all? Check routing before blaming Snort. Ping from recon-node to field-portal. tcpdump on the IDS interface. Verify traffic is flowing through the sensor.

---

## Resources

| Resource | URL |
|---|---|
| Snort Official Site | <https://www.snort.org> |
| Snort 2.9 Users Manual | <https://www.snort.org/documents> |
| Community Rules | <https://www.snort.org/downloads/community/community-rules.tar.gz> |
| Snort Rule Writing Guide | <https://docs.snort.org/rules/> |
| MITRE ATT&CK | <https://attack.mitre.org/> |

---

*"An organization that thinks it has perfect security is either lying to itself or has never been seriously tested."*
*— Bruce Schneier*

---

**Good hunting, Blue Cell. The wire doesn't lie.**

*— CipherWatch Operations*
