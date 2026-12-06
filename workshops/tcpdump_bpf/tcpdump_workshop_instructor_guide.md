# tcpdump Workshop - Instructor Guide
**Lab Setup and Teaching Notes for 1-2 Hour Workshop**

---

## Workshop Overview

**Duration**: 1-2 hours
**Target Audience**: Undergraduate Ethical Hacking students (basic networking knowledge)
**Format**: Lecture + Hands-on Labs
**Prerequisites**: Basic understanding of TCP/IP, ports, and protocols

---

## Suggested Timeline

### Option A: 1-Hour Workshop (Condensed)
```
00:00-00:10  Introduction & Setup (10 min)
00:10-00:25  tcpdump Basics & BPF Syntax (15 min)
00:25-00:50  Hands-on: Use Case 1 (Port Scan Detection) (25 min)
00:50-01:00  Q&A and Wrap-up (10 min)
```

### Option B: 2-Hour Workshop (Recommended)
```
00:00-00:10  Introduction & Lab Setup (10 min)
00:10-00:30  tcpdump Fundamentals & Demo (20 min)
00:30-00:50  BPF Syntax & Progressive Examples (20 min)
00:50-01:20  Use Case 1: Incident Response (30 min)
01:20-01:45  Use Case 2 OR 3: Student Choice (25 min)
01:45-02:00  Wrap-up, Best Practices, Q&A (15 min)
```

---

## Pre-Workshop Preparation

### Instructor Checklist

- [ ] Prepare lab environment (see Lab Setup section below)
- [ ] Test all tcpdump commands on your system
- [ ] Generate sample PCAP files for students
- [ ] Print/distribute workshop materials
- [ ] Set up screen sharing/projector
- [ ] Prepare demo capture of your own traffic
- [ ] Review ethical hacking policies with students
- [ ] Obtain any necessary permissions for lab network monitoring

### Student Prerequisites

Students should have:
- [ ] Laptop with Linux (preferred), macOS, or Windows with WSL2
- [ ] Root/sudo access on their machines
- [ ] tcpdump installed (or time to install during setup)
- [ ] Basic command-line proficiency
- [ ] Text editor (vim, nano, or VS Code)
- [ ] Wireshark installed (optional, for PCAP analysis)

---

## Lab Setup Options

### Option 1: Isolated Lab Network (Recommended)
**Best for**: Controlled environment, realistic scenarios

**Requirements:**
- Virtual network (VLAN) isolated from production
- VMs or physical machines for students
- Target VMs for scanning/testing
- Network tap or mirroring capability (optional)

**Setup:**
```
[Student VMs] ←→ [Lab Switch] ←→ [Target Services VM]
                      ↓
                [Instructor Monitor]
```

**Target Services VM should run:**
- SSH (port 22)
- HTTP server (port 80)
- HTTPS server (port 443)
- FTP server (port 21) - optional
- MySQL (port 3306) - optional

**Quick Docker Setup:**
```bash
# Run a simple web server target
docker run -d -p 80:80 -p 443:443 --name web-target nginx

# Run SSH target
docker run -d -p 2222:22 --name ssh-target rastasheep/ubuntu-sshd

# Run vulnerable web app (for Use Case 2)
docker run -d -p 8080:80 --name vulnerable-webapp webgoat/webgoat-8.0
```

### Option 2: Live Traffic Capture (Simple)
**Best for**: Quick setup, minimal infrastructure

Students capture their own traffic:
- Browse websites (HTTP/HTTPS)
- Ping hosts
- SSH to remote servers
- Use curl/wget

**Pros**: No setup required, uses real traffic
**Cons**: Less control, dependent on internet, privacy concerns

### Option 3: Pre-Captured PCAP Files (Fallback)
**Best for**: No network access, consistent student experience

**Provide students with:**
- `port_scan.pcap` - Contains port scan traffic
- `http_login.pcap` - Contains cleartext credentials
- `network_issue.pcap` - Contains retransmissions and RST packets

**Generate sample PCAPs:**
```bash
# Capture a port scan (run nmap on target, capture with tcpdump)
sudo nmap -sS 192.168.1.100 -p 1-1000 &
sudo tcpdump -i eth0 -w port_scan.pcap 'host 192.168.1.100' -c 1000

# Capture HTTP login (use curl to test)
sudo tcpdump -i eth0 -w http_login.pcap 'port 80' &
curl -d "username=admin&password=test123" http://testsite.local/login

# Simulate network issues (use tc to add packet loss)
sudo tc qdisc add dev eth0 root netem loss 10%
sudo tcpdump -i eth0 -w network_issue.pcap 'host 192.168.1.100' -c 500
# Generate traffic while capturing
```

---

## Teaching Tips

### Introduction (10 minutes)

**Key Points to Cover:**
1. What is tcpdump and why it matters
2. Legal and ethical considerations (emphasize authorization)
3. Real-world applications in cybersecurity
4. Overview of workshop structure

**Demo Idea:**
```bash
# Show a simple capture live
sudo tcpdump -i eth0 -c 10 -nn

# Then visit a website in browser while capturing
sudo tcpdump -i eth0 -nn 'port 80 or port 443'
```

**Talking Points:**
- "Every packet tells a story"
- "This is what attackers see on the network"
- "Same tool used by defenders and attackers - it's about authorization"

### tcpdump Basics (20 minutes)

**Teaching Strategy:** Build complexity gradually

1. **Start Simple:**
   ```bash
   sudo tcpdump -i eth0
   ```
   *Show overwhelming output, explain why filtering is needed*

2. **Add Basic Filters:**
   ```bash
   sudo tcpdump -i eth0 -c 10
   sudo tcpdump -i eth0 -nn
   sudo tcpdump -i eth0 port 80
   ```

3. **Demonstrate Saving/Reading:**
   ```bash
   sudo tcpdump -i eth0 -w demo.pcap -c 50
   tcpdump -r demo.pcap
   ```

4. **Show Verbose Output:**
   ```bash
   tcpdump -r demo.pcap -vv -X
   ```

**Common Student Mistakes:**
- Forgetting `sudo` (permission denied errors)
- Not using `-nn` (slow DNS lookups)
- Overwhelming output (not using `-c` or specific filters)
- Wrong interface (use `tcpdump -D` to list)

### BPF Syntax (20 minutes)

**Teaching Strategy:** Use visual diagrams and examples

**Recommended Order:**
1. Type qualifiers: `host`, `net`, `port`
2. Direction qualifiers: `src`, `dst`
3. Protocol qualifiers: `tcp`, `udp`, `icmp`
4. Logical operators: `and`, `or`, `not`
5. Complex filters: Parentheses and precedence

**Interactive Exercise:**
Give students a scenario and have them write the filter:
- "Capture all HTTP traffic from your laptop"
  - *Answer: `src host [your-ip] and port 80`*
- "Capture everything except SSH"
  - *Answer: `not port 22`*
- "Capture SYN packets to any port"
  - *Answer: `tcp[tcpflags] & tcp-syn != 0`*

**Whiteboard/Slide Idea:**
```
BPF Filter Anatomy:

[Protocol] [Direction] [Type] [Value] [Operator] ...

Examples:
tcp        src         port    80
icmp
           dst         host    192.168.1.1
```

### Use Cases (60-90 minutes)

**Teaching Strategy:** Instructor-led demo → Guided practice → Independent work

#### Use Case 1: Port Scan Detection (Recommended First)

**Why Start Here:**
- Easy to understand (clear attacker/defender scenario)
- Visual pattern recognition (multiple SYN packets)
- Immediate practical value for security roles

**Delivery:**
1. **Explain Scenario** (3 min) - Read scenario, set context
2. **Live Demo** (10 min) - Instructor runs actual port scan while capturing
3. **Guided Practice** (12 min) - Students follow along with provided PCAP
4. **Analysis** (5 min) - Discuss findings, answer questions

**Demo Setup:**
```bash
# Terminal 1 (Instructor - Attacker VM)
nmap -sS 192.168.10.50 -p 1-1000

# Terminal 2 (Instructor - Defender VM)
sudo tcpdump -i eth0 -nn 'dst host 192.168.10.50 and tcp[tcpflags] & tcp-syn != 0'
```

**Expected Student Challenges:**
- Understanding TCP flags (`tcp[tcpflags]` syntax)
- Interpreting rapid output
- Distinguishing SYN from SYN-ACK

**Pro Tip:** Use `tcpdump ... | tee capture.txt` to save output for later review

#### Use Case 2: Penetration Testing (Hands-on Security)

**Why This One:**
- Directly relevant to ethical hacking students
- Shows offensive security perspective
- Teaches documentation skills

**Delivery:**
1. **Emphasize Authorization** (2 min) - Review legal requirements
2. **Demo Attack + Capture** (10 min) - Show SQL injection while capturing
3. **Credential Extraction** (8 min) - Parse HTTP POST for passwords
4. **Report Writing** (5 min) - Show how to document findings

**Demo Attack:**
```bash
# Terminal 1: Start capture
sudo tcpdump -i eth0 -A -s 0 -w pentest.pcap 'host [target] and port 80'

# Terminal 2: Run attacks
curl "http://target/login" -d "username=admin&password=test123"
curl "http://target/products?id=1' OR '1'='1"
curl "http://target/search?q=<script>alert('XSS')</script>"

# Terminal 1: Analyze
tcpdump -r pentest.pcap -A | grep -i password
```

#### Use Case 3: Network Troubleshooting (Defensive Skills)

**Why This One:**
- Practical for any IT role
- Teaches diagnostic thinking
- Less "attack-focused" for varied student interests

**Delivery:**
1. **Present Problem** (3 min) - Users can't access file server
2. **Systematic Troubleshooting** (15 min) - Show diagnostic process
3. **Root Cause Analysis** (7 min) - Identify firewall timeout issue

**Demo Issue Simulation:**
```bash
# Simulate connection issues with iptables
sudo iptables -A INPUT -p tcp --dport 445 -j DROP

# Students troubleshoot:
sudo tcpdump -i eth0 'port 445'
# They'll see SYN retransmissions but no SYN-ACK
```

---

## Assessment Ideas

### Quick Quiz (Optional)
1. What does the `-nn` flag do in tcpdump?
2. Write a BPF filter to capture HTTP traffic from IP 192.168.1.50
3. What TCP flag indicates the start of a connection?
4. How do you save a capture to a file?
5. What's the difference between `and` and `or` in BPF?

### Practical Assessment
Give students a PCAP file and ask:
1. Identify the attacker's IP address
2. List all ports that were scanned
3. Which ports are open?
4. Extract any credentials found
5. Write a BPF filter to isolate just the attack traffic

### Take-Home Lab
Assign students to:
1. Capture their own web browsing traffic
2. Identify at least 5 different protocols
3. Find an example of the TCP 3-way handshake
4. Document findings in a short report

---

## Common Issues & Solutions

### Issue: "Permission denied" errors
**Solution:**
```bash
sudo tcpdump ...
# Or grant capability:
sudo setcap cap_net_raw,cap_net_admin=eip /usr/bin/tcpdump
```

### Issue: tcpdump not found
**Solution:**
```bash
# Ubuntu/Debian
sudo apt-get update && sudo apt-get install tcpdump

# RHEL/CentOS
sudo yum install tcpdump

# macOS
# Already installed by default
```

### Issue: No packets captured
**Solution:**
- Check interface name with `tcpdump -D` or `ip link show`
- Verify network cable is connected
- Check firewall rules aren't blocking traffic
- Use `sudo` for permission

### Issue: Too much output, can't read
**Solution:**
```bash
# Limit packet count
tcpdump -c 20

# Write to file for later analysis
tcpdump -w capture.pcap

# Use specific filters
tcpdump 'port 80'
```

### Issue: Students can't see their own traffic
**Explanation:**
- localhost traffic (127.0.0.1) often doesn't go through physical interface
- Use `tcpdump -i lo` for localhost traffic
- Or connect to remote services for visible traffic

---

## Additional Resources for Students

### Online Practice Resources
- **Malware-traffic-analysis.net** - Real-world malware PCAPs
- **PacketLife.net** - Capture samples and tutorials
- **PCAP-Replay.com** - Practice with sample captures
- **HackTheBox/TryHackMe** - Network forensics challenges

### Cheat Sheets
- tcpdump manpage: `man tcpdump`
- BPF syntax: `man pcap-filter`
- Daniel Miessler's tcpdump guide
- SANS tcpdump cheat sheet

### Next Steps After Workshop
1. **Practice daily** - Capture your own traffic regularly
2. **Learn Wireshark** - GUI complement to tcpdump
3. **Study protocols** - Deep dive into TCP/IP, HTTP, DNS
4. **Combine with tools** - Use with nmap, Burp Suite, etc.
5. **Real-world scenarios** - Apply to CTF challenges

---

## Ethical Hacking Class Integration

### Assignment Ideas

**Week 1-2: Network Reconnaissance**
- Use tcpdump to capture port scan traffic
- Compare Nmap, Masscan output via packet capture
- Document network mapping techniques

**Week 3-4: Web Application Testing**
- Capture OWASP Top 10 vulnerabilities in traffic
- Extract SQLi, XSS payloads from PCAPs
- Document attack signatures

**Week 5-6: Network Security Monitoring**
- Set up tcpdump for IDS-like monitoring
- Create custom BPF rules for attack detection
- Build a simple SIEM correlation rule

**Week 7-8: Incident Response**
- Analyze breach scenario using provided PCAPs
- Perform timeline analysis
- Write incident report with packet evidence

### Integration with Other Tools

**tcpdump + Nmap:**
```bash
# Capture while scanning
sudo tcpdump -i eth0 -w nmap_scan.pcap &
TCPDUMP_PID=$!
nmap -sS -sV target.com
sudo kill $TCPDUMP_PID
```

**tcpdump + Wireshark:**
```bash
# Capture with tcpdump, analyze in Wireshark
sudo tcpdump -i eth0 -w capture.pcap -s 0
wireshark capture.pcap &
```

**tcpdump + Metasploit:**
```bash
# Monitor exploitation attempts
sudo tcpdump -i eth0 -w exploit.pcap 'host [target]' &
msfconsole
msf> use exploit/...
```

---

## Instructor Self-Assessment

After the workshop, reflect on:
- [ ] Did students grasp BPF syntax fundamentals?
- [ ] Were hands-on exercises at the right difficulty level?
- [ ] Did timing allow for all planned content?
- [ ] Were students engaged during demos?
- [ ] What questions were most common? (Address in future)
- [ ] What technical issues occurred? (Prepare better next time)
- [ ] Did students understand ethical considerations?

---

## Workshop Variants

### Defensive Security Focus
- Emphasize Use Case 1 (Incident Response) and 3 (Troubleshooting)
- Add: DDoS detection, botnet C2 traffic analysis
- Integrate with IDS/IPS concepts

### Offensive Security Focus
- Emphasize Use Case 2 (Penetration Testing)
- Add: Capturing hash cracking, credential theft analysis
- Cover: Evading detection, cleaning up artifacts

### Network Forensics Focus
- Deep dive into PCAP analysis workflows
- Teach: Timeline reconstruction, IOC extraction
- Tools integration: tcpdump → Wireshark → NetworkMiner

---

## Sample Workshop Slides Outline

**Slide 1:** Title - tcpdump & BPF Workshop
**Slide 2:** Agenda & Learning Objectives
**Slide 3:** What is tcpdump? (with screenshot)
**Slide 4:** Legal & Ethical Considerations ⚖️
**Slide 5:** OSI Model Review
**Slide 6:** TCP/IP Quick Refresher
**Slide 7:** TCP 3-Way Handshake Diagram
**Slide 8:** tcpdump Basic Syntax
**Slide 9:** Essential Flags & Options (table)
**Slide 10:** Live Demo - First Capture
**Slide 11:** Understanding Output Format (annotated)
**Slide 12:** BPF Filter Primitives
**Slide 13:** BPF Logical Operators
**Slide 14:** BPF Examples Progression
**Slide 15:** Advanced: TCP Flag Filters
**Slide 16:** Use Case 1 - Port Scan Detection
**Slide 17:** Use Case 2 - Penetration Testing
**Slide 18:** Use Case 3 - Network Troubleshooting
**Slide 19:** Best Practices Summary
**Slide 20:** Next Steps & Resources
**Slide 21:** Q&A

---

## Final Instructor Notes

### Key Messages to Reinforce
1. **Authorization is non-negotiable** - Repeat multiple times
2. **Start simple, build complexity** - Don't overwhelm
3. **Filtering is essential** - Raw traffic is too noisy
4. **Practice makes perfect** - Encourage daily use
5. **Combine tools** - tcpdump is one piece of the puzzle

### Creating a Positive Learning Environment
- Encourage questions (no "stupid" questions)
- Share your own tcpdump learning journey
- Provide real-world war stories (anonymized)
- Celebrate student discoveries during labs
- Emphasize curiosity and experimentation (in safe environments)

### Follow-Up After Workshop
- Share additional resources via email/LMS
- Create a forum/Slack channel for ongoing questions
- Post solutions to practice questions
- Offer office hours for struggling students
- Share interesting PCAPs for extra practice

---

**Good luck with your workshop! Your students are about to gain a superpower. 🚀**

*Questions? Feel free to reach out or consult the main workshop guide and use cases documents.*
