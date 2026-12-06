# Scapy Workshop - Complete Materials Summary

## 📚 All Workshop Files Created

### Main Teaching Materials

✅ **scapy_workshop_guide.md** (Comprehensive Guide)
- **Section A**: Using Scapy from the Command Line (REPL)
  - Interactive packet manipulation
  - Layer exploration with ls()
  - Creating and sending packets
  - Sniffing and PCAP operations
  - REPL tips and tricks
- **Section B**: Using Scapy as a Python Library
  - Script structure and best practices
  - 7 complete example scripts with explanations
  - Integration patterns
  - Threading and concurrency
- Advanced techniques (fragmentation, fuzzing, custom protocols)
- Complete quick reference guide
- Practice exercises

✅ **scapy_use_cases.md** (Practical Scenarios)
Three detailed use cases with both REPL and scripted solutions:

**Use Case 1: Incident Response - Port Scan Detection**
- Analyze scanning patterns in PCAPs
- Craft custom port scans for testing
- Build automated scan detector
- Compare to tcpdump approach

**Use Case 2: Penetration Testing - Packet Crafting**
- Extract credentials programmatically
- Craft custom HTTP requests
- Fuzz applications
- Automate security testing

**Use Case 3: Network Troubleshooting - Active Testing**
- Perform active diagnostics
- Test MTU and fragmentation
- Debug connectivity issues
- Verify firewall rules

✅ **scapy_workshop_instructor_guide.md** (Teaching Guide)
- Workshop timelines (1-hour, 2-hour, extended formats)
- Lab setup options (VMs, Docker, cloud, local)
- Teaching strategies by section
- Common student issues and solutions
- Assessment ideas
- Jupyter notebook integration guide
- Ethics and legal reminders

---

## 🔧 Example Scripts & Notebooks

### Python Scripts (scapy_examples/)

✅ **01_simple_ping.py** - Beginner
- Basic ICMP ping implementation
- Demonstrates packet creation and sr1()
- Command-line argument handling
- Foundation for more complex tools

✅ **02_port_scanner.py** - Intermediate
- Full-featured TCP SYN scanner
- Supports single port, comma-separated, and ranges
- Color-coded output
- Rate limiting and connection cleanup
- Professional summary output

✅ **03_pcap_analyzer.py** - Intermediate
- Comprehensive PCAP analysis
- Protocol distribution statistics
- Top talkers analysis
- Port and service identification
- Anomaly detection
- Security findings report

✅ **04_arp_scanner.py** - Intermediate
- Network host discovery via ARP
- MAC vendor identification
- Results export to file
- CIDR notation support
- Formatted table output

✅ **scapy_workshop.ipynb** - Interactive Notebook
- 8-part progressive tutorial
- Hands-on exercises with solutions
- Live packet capture demonstrations
- Visualization with matplotlib
- Copy-paste ready code cells
- Integrated challenges

✅ **README.md** (Examples Directory)
- Complete documentation for all scripts
- Usage instructions and examples
- Learning path guidance
- Common modifications
- Troubleshooting guide
- Practice exercises

---

## 📋 Workshop Structure

### Building on tcpdump Knowledge

This workshop **sequentially follows** the tcpdump workshop:

| Concept | tcpdump Workshop | Scapy Workshop |
|---------|------------------|----------------|
| **Port Scan Detection** | Passive capture with BPF | Active scanning + analysis |
| **Credential Extraction** | grep + manual | Programmatic extraction |
| **Network Troubleshooting** | Passive observation | Active testing |
| **Packet Analysis** | View existing traffic | Create and send packets |

**Key Differences:**
- tcpdump = **Passive** (camera)
- Scapy = **Active** (camera + Photoshop)

---

## 🎯 Learning Objectives Met

### Section A: REPL (Command Line)
Students will be able to:
- ✅ Start and navigate Scapy interactive shell
- ✅ Explore protocols with ls() and lsc()
- ✅ Create packets by stacking layers
- ✅ Send packets with send(), sr(), sr1()
- ✅ Sniff traffic with filters
- ✅ Read and write PCAP files
- ✅ Access and modify packet fields
- ✅ Perform quick network tests interactively

### Section B: Python Library
Students will be able to:
- ✅ Import and use Scapy in Python scripts
- ✅ Structure scripts following best practices
- ✅ Parse command-line arguments
- ✅ Handle errors and exceptions
- ✅ Process multiple packets efficiently
- ✅ Extract and analyze data programmatically
- ✅ Automate repetitive security tasks
- ✅ Build production-ready security tools

### Overall Competencies
- ✅ Craft custom packets for any protocol
- ✅ Perform active network reconnaissance
- ✅ Analyze traffic programmatically
- ✅ Build automated security testing tools
- ✅ Understand ethical and legal implications
- ✅ Integrate Scapy with other Python libraries

---

## ⏱️ Workshop Timeline Options

### Option 1: 1-Hour Condensed
```
00:00-00:05  Introduction (5 min)
00:05-00:20  Section A: REPL Basics (15 min)
00:20-00:40  Use Case 1: Port Scanning (20 min)
00:40-00:55  Section B: Python Scripting (15 min)
00:55-01:00  Wrap-up (5 min)
```
**Best for:** Quick introduction, time-constrained classes

### Option 2: 2-Hour Standard
```
00:00-00:10  Introduction & tcpdump review (10 min)
00:10-00:35  Section A: REPL Interactive (25 min)
00:35-01:05  Use Case 1: Port Scanning Hands-on (30 min)
01:05-01:35  Section B: Python Scripting + Use Case 2 (30 min)
01:35-01:50  Use Case 3 or Advanced Topics (15 min)
01:50-02:00  Best Practices, Ethics, Q&A (10 min)
```
**Best for:** Complete coverage, balanced theory/practice

### Option 3: 3-Hour Extended (With Jupyter)
```
00:00-00:10  Setup & Introduction
00:10-00:40  Section A: REPL Demo
00:40-01:20  Use Case 1 + Short Break
01:20-01:50  Section B: Python Scripting
01:50-02:20  Use Case 2: Hands-on Coding
02:20-02:40  Jupyter Notebook Lab
02:40-03:00  Advanced Topics, Q&A, Wrap-up
```
**Best for:** Deep dive, allows for extensive practice

---

## 🚀 Quick Start Guide

### For Instructors:

**1. Review Materials:**
```bash
cd /home/mguirao/code/infosec
cat scapy_workshop_guide.md          # Main teaching content
cat scapy_use_cases.md                # Practical scenarios
cat scapy_workshop_instructor_guide.md # Teaching tips
```

**2. Test Scripts:**
```bash
cd scapy_examples
sudo python3 01_simple_ping.py 8.8.8.8
sudo python3 02_port_scanner.py scanme.nmap.org 80,443
```

**3. Set Up Lab:**
- Option A: Use tcpdump lab (if already set up)
- Option B: Create new VMs with Docker (see instructor guide)
- Option C: Use cloud instances

**4. Prepare Distribution:**
```bash
# Create student package
zip -r scapy_workshop.zip \
  scapy_workshop_guide.md \
  scapy_use_cases.md \
  scapy_examples/
```

### For Students:

**1. Install Prerequisites:**
```bash
# Python 3
python3 --version

# Install Scapy
sudo pip3 install scapy

# (Optional) Jupyter
pip3 install jupyter matplotlib
```

**2. Verify Installation:**
```bash
python3 -c "from scapy.all import *; print('Ready!')"
```

**3. Download Materials:**
```bash
# From instructor-provided link or:
git clone [repository-url]
cd scapy_workshop
```

**4. Start Learning:**
- Read `scapy_workshop_guide.md`
- Try examples from `scapy_examples/`
- Work through use cases
- Complete Jupyter notebook

---

## 📊 File Organization

```
Workshop Materials:
├── scapy_workshop_guide.md              # Main guide (Section A + B)
├── scapy_use_cases.md                   # 3 practical scenarios
├── scapy_workshop_instructor_guide.md   # Teaching guide
├── SCAPY_WORKSHOP_SUMMARY.md            # This file
│
└── scapy_examples/                      # Runnable examples
    ├── README.md                        # Examples documentation
    ├── 01_simple_ping.py               # Beginner: ICMP ping
    ├── 02_port_scanner.py              # Intermediate: TCP scan
    ├── 03_pcap_analyzer.py             # Intermediate: PCAP analysis
    ├── 04_arp_scanner.py               # Intermediate: ARP discovery
    └── scapy_workshop.ipynb            # Interactive notebook

Integration with tcpdump:
├── sample_pcaps/                        # From tcpdump workshop
│   ├── 01_port_scan.pcap               # Used in Scapy Use Case 1
│   ├── 02_http_credentials.pcap        # Used in Scapy Use Case 2
│   └── ...                             # Other PCAPs
```

---

## 🎓 Curriculum Integration

### Week-by-Week Integration (Example)

**Week 1-2:** Networking Fundamentals
- TCP/IP basics
- Protocol headers
- Packet structure

**Week 3:** tcpdump Workshop
- Passive packet capture
- BPF filtering
- PCAP analysis

**Week 4:** 🆕 Scapy Workshop
- Active packet crafting
- Python scripting
- Automation

**Week 5:** Combined Project
- Students build tool using both tcpdump and Scapy
- Example: IDS that captures with tcpdump, analyzes with Scapy

### Assignments Based on Scapy

**Assignment 1 (Beginner):**
Create a subnet scanner that pings all hosts in 192.168.1.0/24 and reports which are alive.

**Assignment 2 (Intermediate):**
Build a service detection tool that scans common ports and identifies running services.

**Assignment 3 (Advanced):**
Implement a simple IDS that detects:
- Port scans (>10 ports from one IP)
- SYN floods (>100 SYNs/second)
- ARP spoofing attacks

**Final Project:**
Design and implement a complete security testing tool combining multiple Scapy techniques.

---

## 🛡️ Ethics & Legal Framework

### Before Every Workshop Session

**Instructor Must:**
1. Read acceptable use policy
2. Review ethical hacking guidelines
3. Emphasize legal consequences
4. Obtain proper authorizations

**Students Must:**
1. Sign lab usage agreement
2. Acknowledge legal responsibilities
3. Understand criminal penalties
4. Commit to ethical use

### During Workshop

**Repeat Often:**
- "Always get written authorization"
- "Unauthorized access is illegal"
- "Think before you scan"
- "Respect others' networks"

### Red Flags to Watch For

Students asking:
- "How do I hide my IP while scanning?"
- "Can this bypass firewalls?"
- "How do I test my neighbor's WiFi?"
- "Can I use this on my school network?"

**Response:** Redirect to authorized use cases, emphasize legal consequences.

---

## 💡 Teaching Tips

### Section A (REPL) Success Strategies

**Start Visual:**
```python
>>> packet = IP(dst="8.8.8.8")/ICMP()
>>> packet.show()  # Visual feedback immediately
```

**Use Tab Completion:**
```python
>>> IP(<TAB>       # Shows parameters
>>> packet.<TAB>   # Shows methods
```

**Encourage Experimentation:**
- "Try changing the TTL and see what happens"
- "What if we send to a different port?"
- "Can you create a UDP packet instead?"

### Section B (Scripts) Success Strategies

**Build Incrementally:**
1. Start with one function
2. Add error handling
3. Add command-line args
4. Add features one at a time

**Live Coding:**
- Type code in front of class
- Make intentional mistakes and fix them
- Show debugging process

**Pair Programming:**
- Students work in pairs
- One drives, one navigates
- Switch roles regularly

---

## 📈 Assessment Methods

### Formative (During Workshop)

**Quick Checks:**
- "Show me a packet with TTL=10"
- "What flag combination is a SYN-ACK?"
- "How do you read a PCAP file?"

**Live Coding:**
- Modify example script
- Add new feature
- Fix bug

### Summative (End of Workshop)

**Practical Exam:**
Given a PCAP file:
1. Extract all scanned ports
2. Identify the attacker IP
3. Determine scan type
4. Calculate scan rate

**Take-Home Project:**
Build a tool that:
- Accepts target as argument
- Performs reconnaissance
- Generates professional report
- Follows ethical guidelines

---

## 🔗 External Resources

### Official Documentation
- Scapy: https://scapy.readthedocs.io
- Python: https://docs.python.org/3/

### Books
- "Black Hat Python" by Justin Seitz
- "Violent Python" by TJ O'Connor
- "Gray Hat Python" by Justin Seitz

### Practice Platforms
- TryHackMe: Scapy rooms
- HackTheBox: Network boxes
- OverTheWire: Networking wargames
- PentesterLab: Practical exercises

### Video Tutorials
- YouTube: "Scapy tutorial"
- Cybrary: Network security courses
- Pluralsight: Python for cybersecurity

---

## 🎯 Next Steps After Workshop

### For Students:

**Immediate (This Week):**
- [ ] Review all example scripts
- [ ] Complete practice exercises
- [ ] Work through use cases
- [ ] Finish Jupyter notebook

**Short-term (This Month):**
- [ ] Build your own tool
- [ ] Contribute to class repository
- [ ] Try CTF challenges
- [ ] Read additional resources

**Long-term (This Semester):**
- [ ] Integrate into other projects
- [ ] Build portfolio of tools
- [ ] Participate in competitions
- [ ] Consider security certifications

### For Instructors:

**After Workshop:**
- [ ] Collect student feedback
- [ ] Note technical issues
- [ ] Update materials
- [ ] Share best practices

**Future Improvements:**
- [ ] Add more use cases
- [ ] Create video tutorials
- [ ] Build online lab
- [ ] Develop assessment rubrics

---

## 🎉 Workshop Success Indicators

### Students Should Be Able To:
- ✅ Explain difference between tcpdump and Scapy
- ✅ Create and send packets interactively
- ✅ Write basic Python scripts using Scapy
- ✅ Analyze PCAPs programmatically
- ✅ Understand when and how to use each tool
- ✅ Articulate ethical and legal considerations

### Red Flags (Need Follow-up):
- ❌ Can't start Scapy REPL
- ❌ Doesn't understand layer stacking
- ❌ Can't write basic Python script
- ❌ Dismisses ethical concerns
- ❌ Wants to "test" unauthorized networks

---

## 📞 Support Resources

### During Workshop:
- Instructor (primary)
- Teaching assistants
- Peer support (encourage!)
- Online documentation

### After Workshop:
- Office hours
- Class forum/Slack
- Stack Overflow
- Scapy mailing list

---

## ✅ Pre-Workshop Checklist

### One Week Before:
- [ ] Send installation instructions
- [ ] Set up lab environment
- [ ] Test all scripts
- [ ] Prepare slides/demos
- [ ] Review ethical guidelines

### One Day Before:
- [ ] Verify lab access
- [ ] Test network connectivity
- [ ] Backup materials
- [ ] Print handouts (optional)
- [ ] Prepare troubleshooting notes

### Day Of:
- [ ] Arrive early
- [ ] Test equipment
- [ ] Have backup plans ready
- [ ] Welcome students
- [ ] Set expectations

---

## 🎊 You're Ready!

You now have:
- ✅ Comprehensive teaching guide with 2 sections
- ✅ Three detailed practical use cases
- ✅ Complete instructor guide
- ✅ Five working example scripts
- ✅ Interactive Jupyter notebook
- ✅ Full documentation and resources

**Total Materials:**
- 4 main documents (200+ pages)
- 5 Python scripts (fully commented)
- 1 Jupyter notebook (8 parts)
- Complete teaching framework

---

## 📝 Quick Reference

### Most Important Files:
1. **scapy_workshop_guide.md** - Start here for content
2. **scapy_workshop_instructor_guide.md** - Teaching strategies
3. **scapy_examples/02_port_scanner.py** - Best complete example
4. **scapy_workshop.ipynb** - Interactive learning

### Quick Commands:
```bash
# Start Scapy REPL
sudo scapy

# Run example
sudo python3 scapy_examples/01_simple_ping.py 8.8.8.8

# Start Jupyter
sudo jupyter notebook --allow-root

# Create student package
zip -r scapy_workshop.zip scapy_workshop_guide.md scapy_examples/
```

---

**Happy Teaching! 🐍🎓**

*Transform your students from packet observers to packet creators!*

**Questions?** Refer to the instructor guide or reach out to the course coordinator.
