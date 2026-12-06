# Scapy Workshop - Instructor Guide
**Lab Setup and Teaching Notes for 1-2 Hour Workshop**

---

## Workshop Overview

**Duration**: 1-2 hours
**Target Audience**: Undergraduate Ethical Hacking students (completed tcpdump workshop)
**Format**: Lecture + Interactive Labs + Hands-on Coding
**Prerequisites**:
- Basic Python knowledge (variables, loops, functions)
- Completed tcpdump workshop (recommended)
- Understanding of TCP/IP networking

---

## Suggested Timeline

### Option A: 1-Hour Workshop (Condensed)
```
00:00-00:05  Introduction & Setup Check (5 min)
00:05-00:20  Scapy REPL Basics (Section A) (15 min)
00:20-00:40  Use Case 1: Port Scan Detection (20 min)
00:40-00:55  Python Scripting Basics (Section B) (15 min)
00:55-01:00  Wrap-up & Resources (5 min)
```

### Option B: 2-Hour Workshop (Recommended)
```
00:00-00:10  Introduction & tcpdump Review (10 min)
00:10-00:35  Scapy REPL - Interactive Session (25 min)
00:35-01:05  Use Case 1: Hands-on Port Scanning (30 min)
01:05-01:35  Python Scripting & Use Case 2 (30 min)
01:35-01:50  Use Case 3 or Advanced Topics (15 min)
01:50-02:00  Best Practices, Ethics, Q&A (10 min)
```

### Option C: Extended 2+ Hour Workshop (With Jupyter Notebooks)
```
00:00-00:10  Setup & Introduction
00:10-00:40  Section A: REPL Interactive Demo
00:40-01:20  Use Case 1 + Break (40 min)
01:20-01:50  Section B: Python Scripting
01:50-02:20  Use Case 2: Hands-on Coding
02:20-02:40  Use Case 3 or Jupyter Notebook Lab
02:40-03:00  Advanced Topics, Q&A, Wrap-up
```

---

## Pre-Workshop Preparation

### Instructor Checklist

#### Technical Setup
- [ ] Verify Scapy installed on instructor machine
- [ ] Test all example scripts work correctly
- [ ] Set up lab VMs (attacker + target)
- [ ] Configure isolated network (VLAN or VirtualBox network)
- [ ] Prepare PCAP files from tcpdump workshop
- [ ] Test screen sharing for terminal output
- [ ] Have backup internet connection (for package installs)

#### Materials
- [ ] Print/distribute workshop guide
- [ ] Prepare example scripts as downloadable files
- [ ] Set up shared folder for script distribution
- [ ] Create Jupyter notebooks (if using)
- [ ] Prepare slides with key concepts

#### Legal/Policy
- [ ] Review institutional acceptable use policy
- [ ] Obtain approval for lab network scanning
- [ ] Prepare authorization forms (if needed)
- [ ] Review ethical hacking policies with students
- [ ] Document all authorized test systems

### Student Prerequisites

**Required:**
- [ ] Laptop with Linux (preferred) or macOS
- [ ] Python 3.6+ installed
- [ ] Scapy installed: `pip3 install scapy`
- [ ] Root/sudo access
- [ ] Text editor or IDE (VS Code, PyCharm, vim)
- [ ] Terminal/command line proficiency

**Recommended:**
- [ ] Completed tcpdump workshop
- [ ] Basic Python experience (variables, loops, functions)
- [ ] Wireshark installed (for PCAP viewing)
- [ ] Git (for cloning example repo)

### Pre-Workshop Student Setup

Send students these instructions **before class**:

```bash
# 1. Verify Python 3
python3 --version  # Should be 3.6+

# 2. Install Scapy
sudo pip3 install scapy

# 3. Test installation
python3 -c "from scapy.all import *; print('Scapy ready!')"

# 4. Test sudo access
sudo scapy
# Type quit() to exit

# 5. Download workshop materials
git clone https://github.com/your-repo/scapy-workshop
cd scapy-workshop
```

---

## Lab Setup Options

### Option 1: Isolated Virtual Network (Recommended)

**Architecture:**
```
[Student VM - Kali Linux] ←→ [Target VM - Metasploitable/DVWA]
           ↓                              ↓
      [Lab Switch - 192.168.100.0/24]
           ↓
  [Instructor Monitor VM]
```

**Setup:**
1. Create isolated network (VMware/VirtualBox/Proxmox)
2. Deploy Kali Linux for students (one per student or shared)
3. Deploy vulnerable targets:
   - Metasploitable 2/3
   - DVWA (Damn Vulnerable Web App)
   - Or simple HTTP server
4. Configure network: 192.168.100.0/24
5. Ensure no route to production networks

**Pros:**
- Complete control, safe environment
- Can perform any attack
- Realistic scenarios

**Cons:**
- Requires infrastructure
- Setup complexity

### Option 2: Docker-Based Lab

**Quick Setup:**
```bash
# Create isolated Docker network
docker network create --subnet=172.25.0.0/16 scapy-lab

# Run target web server
docker run -d --name target-web --network scapy-lab \
  -p 8080:80 vulnerables/web-dvwa

# Run SSH target
docker run -d --name target-ssh --network scapy-lab \
  -p 2222:22 rastasheep/ubuntu-sshd

# Students use Scapy from host machine
```

**Pros:**
- Fast setup, easy to replicate
- Isolated by default
- Easy cleanup

**Cons:**
- Docker networking quirks
- May need host networking for some tasks

### Option 3: Cloud-Based Lab (AWS/Azure/GCP)

Use cloud instances with proper security groups:
- Only allow connections from student IP range
- Destroy after class
- Use educational credits

### Option 4: Local Loopback (No Infrastructure)

Students work on their own machines:
- Test against localhost
- Use PCAP files for analysis
- Limited attack simulation

**Pros:**
- Zero infrastructure
- Works anywhere

**Cons:**
- Less realistic
- Can't demonstrate all attacks

---

## Teaching Tips by Section

### Introduction (10 minutes)

**Goal:** Connect to tcpdump knowledge, build excitement

**Key Points:**
1. "In tcpdump, you were photographers. In Scapy, you're artists."
2. Show side-by-side comparison:
   - tcpdump: "Here's what I captured"
   - Scapy: "Here's what I created and sent"
3. Emphasize power = responsibility

**Demo:** Live comparison
```bash
# Terminal 1: tcpdump
sudo tcpdump -i eth0 -c 5 icmp

# Terminal 2: Scapy
sudo scapy
>>> send(IP(dst="8.8.8.8")/ICMP())
```

Show students how tcpdump captures what Scapy creates.

### Section A: Scapy REPL (25 minutes)

**Teaching Strategy:** Learn-by-doing with immediate feedback

#### Segment 1: Getting Comfortable (5 min)

Start with exploration, not creation:
```python
>>> ls()              # "Let's see what's available"
>>> ls(IP)            # "Let's examine IP protocol"
>>> ls(TCP)           # "Now TCP"
```

**Teaching Tip:** Let students explore for 2-3 minutes. Ask:
- "What fields does TCP have?"
- "What's the default TTL for IP?"

#### Segment 2: Creating First Packet (8 min)

Build complexity gradually:

**Step 1:** Simple packet
```python
>>> packet = IP(dst="8.8.8.8")
>>> packet.show()
```
Ask: "What's missing? What did Scapy fill in automatically?"

**Step 2:** Add ICMP layer
```python
>>> packet = IP(dst="8.8.8.8")/ICMP()
>>> packet.show()
```
Explain the `/` operator as "stacking layers"

**Step 3:** Send it!
```python
>>> send(packet)
```

**Common Student Mistakes:**
- Forgetting `sudo` → Permission denied
- Syntax errors with `/` operator
- Not assigning to variable before calling methods

#### Segment 3: Send and Receive (7 min)

Progress to interactive packets:

```python
>>> response = sr1(IP(dst="8.8.8.8")/ICMP())
>>> response.show()
```

**Teaching Point:** Explain difference between:
- `send()` - fire and forget
- `sr()` - send and receive multiple
- `sr1()` - send and receive one

**Interactive Exercise:**
Have students ping different hosts and compare TTL values:
```python
>>> sr1(IP(dst="8.8.8.8")/ICMP()).ttl
>>> sr1(IP(dst="1.1.1.1")/ICMP()).ttl
```

#### Segment 4: Sniffing (5 min)

Show passive capabilities:
```python
>>> packets = sniff(count=5)
>>> packets.summary()
```

**Quick Challenge:**
"Can anyone filter for just HTTP traffic?"
```python
>>> sniff(filter="tcp port 80", count=5)
```

### Section B: Python Scripting (30 minutes)

**Teaching Strategy:** From REPL to reproducible scripts

#### Segment 1: Script Structure (8 min)

**Show template:**
```python
#!/usr/bin/env python3
from scapy.all import *

def main():
    # Code here
    pass

if __name__ == "__main__":
    main()
```

**Explain:**
- Shebang line (makes it executable)
- Import statement (why `from scapy.all import *`)
- main() function (organization)
- if __name__ guard (best practice)

**Live Demo:** Convert REPL command to script
```python
# What we did in REPL:
>>> send(IP(dst="8.8.8.8")/ICMP())

# As a script:
#!/usr/bin/env python3
from scapy.all import *

def ping(target):
    send(IP(dst=target)/ICMP())

if __name__ == "__main__":
    ping("8.8.8.8")
```

#### Segment 2: Adding Functionality (12 min)

Build up a useful script incrementally:

**Version 1: Basic ping**
```python
def ping(target):
    response = sr1(IP(dst=target)/ICMP(), timeout=2, verbose=False)
    if response:
        return True
    return False
```

**Version 2: With output**
```python
def ping(target):
    response = sr1(IP(dst=target)/ICMP(), timeout=2, verbose=False)
    if response:
        print(f"✓ {target} is UP")
        return True
    else:
        print(f"✗ {target} is DOWN")
        return False
```

**Version 3: Command-line arguments**
```python
import sys

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 ping.py <target>")
        sys.exit(1)

    target = sys.argv[1]
    ping(target)
```

**Teaching Point:** Show progression from simple to polished tool.

#### Segment 3: Practical Example (10 min)

Walk through the port scanner script:

**Start with pseudocode on whiteboard:**
```
1. Take target and port as input
2. Create SYN packet
3. Send and wait for response
4. Check response flags
5. Print result
```

**Then show actual code:**
```python
def scan_port(target, port):
    syn = IP(dst=target)/TCP(dport=port, flags="S")
    response = sr1(syn, timeout=1, verbose=False)

    if response and response[TCP].flags == "SA":
        return "Open"
    elif response and response[TCP].flags == "RA":
        return "Closed"
    else:
        return "Filtered"
```

**Live Demo:** Run the script, show results

**Common Student Issues:**
- Forgetting `sudo` when running script
- Import errors (scapy not installed)
- Timeout too short (no response)
- Not suppressing verbose output

---

## Use Case Delivery

### Use Case 1: Port Scan Detection (30 min)

**Goal:** Show both sides - detection and execution

#### Part 1: Detection (15 min)

**Setup:**
1. Display PCAP from tcpdump workshop
2. "Last time, we detected this with tcpdump. Now let's analyze it programmatically."

**Live Coding Session:**
```python
>>> packets = rdpcap("01_port_scan.pcap")
>>> # How many packets?
>>> len(packets)
>>> # Filter for SYN
>>> syns = [p for p in packets if TCP in p and p[TCP].flags == "S"]
>>> # What ports?
>>> ports = [p[TCP].dport for p in syns]
>>> set(ports)
```

**Teaching Points:**
- List comprehensions for filtering
- Accessing packet layers and fields
- Python's built-in functions (len, set)

**Student Exercise (5 min):**
"Now you try: Extract all unique source IPs"
```python
>>> src_ips = [p[IP].src for p in syns if IP in p]
>>> set(src_ips)
```

#### Part 2: Execution (15 min)

**Demo:** Live port scan
```python
>>> target = "192.168.100.10"  # Lab target
>>> ports = [22, 80, 443]
>>>
>>> for port in ports:
...     pkt = IP(dst=target)/TCP(dport=port, flags="S")
...     resp = sr1(pkt, timeout=1, verbose=False)
...     if resp and resp[TCP].flags == "SA":
...         print(f"Port {port}: OPEN")
...     else:
...         print(f"Port {port}: CLOSED/FILTERED")
```

**Then show the full script:** Walk through port_scanner.py

**Student Exercise (10 min):**
"Modify the script to scan ports 1-100"
- Provide starter code
- Circulate to help struggling students
- Show solutions from fast students

### Use Case 2: Pentesting (30 min)

**Teaching Strategy:** Demonstrate power + responsibility

#### Part 1: Credential Extraction (15 min)

**Setup:**
1. Show PCAP with credentials
2. "tcpdump + grep worked, but let's be smarter"

**Live Demo:**
```python
>>> packets = rdpcap("02_http_credentials.pcap")
>>>
>>> for pkt in packets:
...     if Raw in pkt:
...         payload = str(pkt[Raw].load)
...         if "password=" in payload:
...             print(payload)
```

**Then show the full script:** credential_extractor.py

**Key Learning:**
- Regular expressions for pattern matching
- Handling binary data (decode with errors='ignore')
- Structured output

#### Part 2: Packet Crafting (15 min)

**Demo:** Craft custom HTTP request
```python
>>> http_req = "GET / HTTP/1.1\r\nHost: target.com\r\n\r\n"
>>> pkt = IP(dst="192.168.100.10")/TCP(dport=80, flags="PA")/http_req
>>> response = sr1(pkt, timeout=2)
>>> if response and Raw in response:
...     print(response[Raw].load.decode())
```

**⚠️ Critical Teaching Moment:**
Stop here and discuss:
- "This is powerful. You can craft any packet."
- "What are the ethical implications?"
- "When is this authorized?"

**Student Discussion (5 min):**
Ask: "What could go wrong if someone uses this maliciously?"

### Use Case 3: Network Troubleshooting (15-25 min)

**Condensed Version (15 min):**

Show one or two diagnostic techniques:

**1. MTU Testing:**
```python
>>> large_pkt = IP(dst="target", flags="DF")/ICMP()/"X"*2000
>>> response = sr1(large_pkt, timeout=2)
>>> # Check for ICMP Type 3 Code 4 (Fragmentation Needed)
```

**2. Traceroute:**
```python
>>> for ttl in range(1, 10):
...     pkt = IP(dst="target", ttl=ttl)/ICMP()
...     resp = sr1(pkt, timeout=1, verbose=False)
...     if resp:
...         print(f"{ttl}: {resp.src}")
```

**Extended Version (25 min):**

Walk through the full network_diagnostic.py script, run live.

---

## Common Issues & Solutions

### Installation Issues

| Issue | Solution |
|-------|----------|
| `ImportError: No module named scapy` | `sudo pip3 install scapy` |
| `Permission denied` when sending | Add `sudo` or set capabilities |
| `OSError: [Errno 19] No such device` | Wrong interface, use `conf.iface = "eth0"` |
| `WARNING: No route found for IPv6` | Normal, can ignore for IPv4 work |

### Runtime Issues

| Issue | Solution |
|-------|----------|
| Packets sent but no response | Check firewall, use correct interface |
| `sr1()` hangs forever | Add `timeout=2` parameter |
| Too much output | Use `conf.verb = 0` or `verbose=False` |
| Can't see own traffic | Loopback doesn't go through physical interface |

### Student Coding Issues

**Problem:** "My script doesn't work"
**Debugging steps:**
1. Check shebang and permissions: `chmod +x script.py`
2. Run with `python3 script.py` not just `./script.py`
3. Add `sudo`: `sudo python3 script.py`
4. Check imports: Make sure Scapy is imported
5. Add verbose back temporarily to see what's happening

---

## Assessment Ideas

### Quick Knowledge Checks

**During Workshop:**
- "What's the difference between `send()` and `sr1()`?"
- "How do you access the destination port of a TCP packet?"
- "What flags indicate a TCP SYN-ACK?"

### Practical Assessment

**Option 1: Live Coding Challenge (10 min)**
"Write a script that:
1. Takes a target IP as argument
2. Sends ICMP ping
3. Prints if host is up or down"

**Option 2: Modify Existing Script (15 min)**
Give students port_scanner.py, ask them to add:
- Banner grabbing
- Save results to file
- Progress indicator

**Option 3: PCAP Analysis (15 min)**
Provide a PCAP, ask students to:
1. Extract all HTTP hosts
2. Count packets per protocol
3. Identify any port scans

### Take-Home Assignment

**Beginner:**
Create a script that performs ICMP ping sweep of a subnet (192.168.1.0/24)

**Intermediate:**
Build a TCP banner grabber that connects to common ports and captures service banners

**Advanced:**
Implement a simple IDS that detects:
- Port scans (>10 ports from one IP)
- SYN floods (>100 SYNs/second)
- ARP spoofing

---

## Advanced Topics (If Time Permits)

### 1. Packet Fragmentation
```python
>>> pkt = IP(dst="target")/ICMP()/"X"*3000
>>> frags = fragment(pkt)
>>> send(frags)
```

### 2. ARP Spoofing (Demo Only - Explain Dangers!)
```python
>>> # DO NOT RUN without authorization!
>>> arp_response = ARP(op=2, pdst="victim", hwdst="victim_mac",
...                    psrc="gateway", hwsrc="attacker_mac")
>>> send(arp_response, count=100)
```

**⚠️ CRITICAL:** Only demonstrate on isolated network, explain legal consequences.

### 3. Custom Protocol Dissector
Show how to create custom protocol handler (10 min example)

### 4. Integration with Other Tools
- Scapy + requests library (web testing)
- Scapy + paramiko (SSH testing)
- Scapy + sqlite (logging results)

---

## Jupyter Notebook Integration

### Why Use Jupyter Notebooks?

**Pros:**
- Interactive coding with instant feedback
- Mix code, output, and documentation
- Easy to share and reproduce
- Students can save their work

**Cons:**
- Requires Jupyter setup
- Some networking tasks need raw sockets (may not work in Jupyter)
- Additional complexity

### Setup Instructions

```bash
# Install Jupyter
pip3 install jupyter

# Install Scapy
pip3 install scapy

# Start Jupyter with sudo (needed for Scapy)
sudo jupyter notebook --allow-root
```

### Notebook Structure

**Notebook 1: Scapy Basics**
- Cell 1: Imports and setup
- Cell 2: Creating packets
- Cell 3: Sending packets
- Cell 4: Sniffing packets
- Cell 5: Exercises

**Notebook 2: Port Scanning**
- Cell 1: Theory and setup
- Cell 2: Single port scan function
- Cell 3: Multiple port scan
- Cell 4: Full script
- Cell 5: Student exercises

**Notebook 3: PCAP Analysis**
- Cell 1: Load PCAP
- Cell 2: Filter packets
- Cell 3: Extract statistics
- Cell 4: Visualization (with matplotlib)
- Cell 5: Challenges

---

## Resources for Students

### Official Documentation
- Scapy documentation: https://scapy.readthedocs.io
- Scapy GitHub: https://github.com/secdev/scapy
- Scapy cheat sheet: Search for "Scapy cheat sheet PDF"

### Practice Platforms
- TryHackMe: Scapy rooms
- HackTheBox: Network challenge boxes
- OverTheWire: Networking wargames
- PentesterLab: Network pentesting exercises

### Books & Tutorials
- "Black Hat Python" by Justin Seitz
- "Violent Python" by TJ O'Connor
- "The Art of Network Penetration Testing" (uses Scapy)
- Scapy tutorial on Security Tube

### Python Resources
- Python official tutorial: python.org/tutorial
- Real Python: realpython.com
- Python for network engineers

---

## Post-Workshop Follow-Up

### Immediate (Within 24 hours)
- [ ] Email workshop materials to students
- [ ] Share example scripts repository
- [ ] Post solutions to exercises
- [ ] Send resources and next steps

### Short-term (Within 1 week)
- [ ] Create forum/Slack for ongoing questions
- [ ] Post additional challenges
- [ ] Share student-created solutions
- [ ] Collect feedback survey

### Long-term (Rest of semester)
- [ ] Integrate Scapy into other labs
- [ ] Create Scapy-based assignments
- [ ] Encourage projects using Scapy
- [ ] Host office hours for help

---

## Ethics & Legal Reminders

### During Workshop - Repeat Often

**Every Section:**
- Before demonstrating attacks: "Remember, authorization required"
- After showing powerful technique: "What are the legal implications?"
- When students ask about advanced attacks: "Yes, it's possible, but when is it legal?"

**Key Phrases:**
- "With great power comes great responsibility"
- "Always get written authorization"
- "Think: would I want someone doing this to my network?"
- "Criminal charges are real - this isn't a game"

### Create Accountability

**Authorization Form:**
Have students sign lab usage agreement:
- I will only scan systems I own or have permission to test
- I understand unauthorized access is illegal
- I will follow the acceptable use policy
- I will not use these techniques outside authorized environments

---

## Instructor Self-Assessment

After workshop:
- [ ] Did students grasp REPL basics?
- [ ] Were they comfortable with Python scripts?
- [ ] Did they understand ethical implications?
- [ ] Were hands-on exercises appropriate difficulty?
- [ ] What questions came up most? (Prepare for next time)
- [ ] What technical issues occurred?
- [ ] Did timing work out?
- [ ] What would you change?

---

## Workshop Variants

### For Different Audiences:

**Computer Science Students (More Programming Focus):**
- Emphasize Python best practices
- Cover advanced coding techniques
- More complex scripts
- Integration with other libraries

**Cybersecurity Students (More Security Focus):**
- Emphasize offensive/defensive balance
- More use cases and scenarios
- Connect to other security tools
- Incident response workflows

**Network Engineering Students (More Troubleshooting):**
- Focus on diagnostic use cases
- Protocol analysis
- Network testing and validation
- Less on offensive techniques

---

## Final Tips

### For Success:

1. **Pace Appropriately**
   - Don't rush through REPL section
   - Students need time to type and experiment
   - Build in 5-minute breaks

2. **Encourage Experimentation**
   - "Try different values and see what happens"
   - "Break it, then fix it"
   - "Make mistakes in a safe environment"

3. **Connect to Real World**
   - Share war stories (anonymized)
   - Show actual CVEs that involved packet crafting
   - Discuss real pentesting engagements

4. **Make It Fun**
   - Gamify exercises (first to scan all ports wins)
   - Show cool demos (packet art, defcon presentations)
   - Celebrate student discoveries

5. **Safety First**
   - Isolated network is non-negotiable
   - Double-check no production network access
   - Monitor student activity
   - Stop any unauthorized scanning immediately

---

**You're ready to teach! Good luck with your Scapy workshop! 🐍🔒**

*Questions? Refer to the main guide or use cases for detailed examples.*
