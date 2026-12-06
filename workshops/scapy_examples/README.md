# Scapy Workshop - Example Scripts

This directory contains ready-to-run Python scripts demonstrating Scapy capabilities for ethical hacking and network analysis.

---

## 📁 Scripts Overview

### 01_simple_ping.py
**Purpose:** Basic ICMP ping implementation
**Difficulty:** Beginner
**Concepts:** Packet creation, sr1(), basic error handling

**Usage:**
```bash
sudo python3 01_simple_ping.py 8.8.8.8
```

**Learning Goals:**
- Create your first Scapy packet
- Send and receive packets
- Handle responses and timeouts
- Command-line argument parsing

---

### 02_port_scanner.py
**Purpose:** TCP SYN port scanner
**Difficulty:** Intermediate
**Concepts:** TCP flags, multiple packets, connection handling

**Usage:**
```bash
# Scan single port
sudo python3 02_port_scanner.py 192.168.1.1 80

# Scan multiple ports (comma-separated)
sudo python3 02_port_scanner.py 192.168.1.1 22,80,443

# Scan port range
sudo python3 02_port_scanner.py 192.168.1.1 1-100
```

**Learning Goals:**
- Understand TCP handshake
- Interpret TCP flags (SYN, SYN-ACK, RST)
- Handle multiple responses
- Implement rate limiting
- Clean up connections (send RST)

---

### 03_pcap_analyzer.py
**Purpose:** Analyze PCAP files programmatically
**Difficulty:** Intermediate
**Concepts:** File I/O, statistics, data analysis

**Usage:**
```bash
python3 03_pcap_analyzer.py ../sample_pcaps/01_port_scan.pcap
```

**Learning Goals:**
- Read PCAP files with rdpcap()
- Filter packets by protocol
- Extract statistics
- Use Python Counter and collections
- Detect anomalies

**Output:**
- Protocol distribution
- Top source/destination IPs
- Most common ports
- Conversation analysis
- Security findings

---

### 04_arp_scanner.py
**Purpose:** Network host discovery via ARP
**Difficulty:** Intermediate
**Concepts:** Layer 2 operations, broadcast, ARP protocol

**Usage:**
```bash
sudo python3 04_arp_scanner.py 192.168.1.0/24
```

**Learning Goals:**
- Work at layer 2 (Ethernet)
- Send broadcast packets
- ARP protocol mechanics
- MAC address vendor identification
- CIDR notation and subnets

---

### scapy_workshop.ipynb
**Purpose:** Interactive learning with Jupyter notebooks
**Difficulty:** Beginner to Intermediate
**Concepts:** All of the above in interactive format

**Usage:**
```bash
# Start Jupyter with root privileges
sudo jupyter notebook --allow-root

# Then open scapy_workshop.ipynb
```

**Contents:**
- Part 1: Setup and imports
- Part 2: Creating packets
- Part 3: Sending/receiving
- Part 4: Port scanning
- Part 5: PCAP analysis
- Part 6: Visualization
- Part 7: Crafting challenges
- Part 8: Live sniffing

---

## 🚀 Getting Started

### Prerequisites

```bash
# Python 3.6+
python3 --version

# Install Scapy
sudo pip3 install scapy

# (Optional) For Jupyter notebook
pip3 install jupyter matplotlib

# (Optional) For advanced features
sudo apt-get install tcpdump
```

### Make Scripts Executable

```bash
chmod +x *.py
```

### Test Installation

```bash
# Quick test
sudo python3 -c "from scapy.all import *; print('Scapy ready!')"

# Run simple ping
sudo python3 01_simple_ping.py 8.8.8.8
```

---

## 📚 Learning Path

### For Beginners:
1. Start with `01_simple_ping.py` - understand basic concepts
2. Try `scapy_workshop.ipynb` - interactive learning
3. Move to `02_port_scanner.py` - more complex operations
4. Experiment with modifications

### For Intermediate:
1. Review all scripts to understand patterns
2. Modify scripts for different use cases
3. Complete use cases from `scapy_use_cases.md`
4. Build your own tools combining concepts

### For Advanced:
1. Extend scripts with new features
2. Integrate with other Python libraries
3. Build complete security tools
4. Create automated testing frameworks

---

## 🔧 Common Modifications

### Adding Features to Port Scanner

**Add banner grabbing:**
```python
def grab_banner(target, port):
    s = socket.socket()
    s.settimeout(2)
    try:
        s.connect((target, port))
        banner = s.recv(1024).decode().strip()
        return banner
    except:
        return None
    finally:
        s.close()
```

**Add service detection:**
```python
def identify_service(port):
    services = {
        21: "FTP", 22: "SSH", 23: "Telnet",
        80: "HTTP", 443: "HTTPS", 3306: "MySQL"
    }
    return services.get(port, "Unknown")
```

**Add progress bar:**
```python
from tqdm import tqdm

for port in tqdm(ports, desc="Scanning"):
    scan_port(target, port)
```

### Enhancing PCAP Analyzer

**Add payload extraction:**
```python
from scapy.all import Raw

for pkt in packets:
    if pkt.haslayer(Raw):
        payload = pkt[Raw].load
        print(payload[:100])  # First 100 bytes
```

**Add time-based analysis:**
```python
times = [float(pkt.time) for pkt in packets]
duration = times[-1] - times[0]
packets_per_second = len(packets) / duration
print(f"Average rate: {packets_per_second:.2f} pps")
```

---

## 🛡️ Security and Ethics

### DO:
- ✅ Only use on networks you own or have written authorization
- ✅ Test in isolated lab environments
- ✅ Read and follow the workshop ethical guidelines
- ✅ Respect rate limits to avoid disrupting services
- ✅ Document all activities

### DON'T:
- ❌ Scan networks without permission
- ❌ Use for unauthorized access attempts
- ❌ Modify scripts to launch DoS attacks
- ❌ Share malicious variants
- ❌ Ignore legal and ethical boundaries

**Remember:** Unauthorized network scanning is illegal in most jurisdictions.

---

## 🐛 Troubleshooting

### Script Won't Run

**Error: `Permission denied`**
```bash
# Solution: Run with sudo
sudo python3 script.py
```

**Error: `No module named scapy`**
```bash
# Solution: Install Scapy
sudo pip3 install scapy
```

**Error: `OSError: [Errno 19] No such device`**
```python
# Solution: Specify correct interface
from scapy.all import conf
conf.iface = "eth0"  # or "wlan0", check with ifconfig/ip addr
```

### No Responses Received

**Check firewall:**
```bash
sudo ufw status
sudo iptables -L
```

**Verify target is up:**
```bash
ping target_ip
```

**Check interface:**
```bash
ip addr show
# Make sure you're using the correct interface
```

### Slow Performance

**Reduce timeout:**
```python
# In sr1()
response = sr1(packet, timeout=0.5)  # Reduce from 2 to 0.5
```

**Add delays between packets:**
```python
import time
time.sleep(0.1)  # 100ms delay
```

---

## 📖 Script Internals

### How 02_port_scanner.py Works

**1. Packet Creation:**
```python
syn = IP(dst=target)/TCP(dport=port, flags="S")
```
- Creates IP packet to target
- Adds TCP layer with SYN flag
- Sets destination port

**2. Send and Receive:**
```python
response = sr1(syn, timeout=1, verbose=False)
```
- Sends packet
- Waits for single response
- Returns None if timeout

**3. Response Analysis:**
```python
if response[TCP].flags == "SA":  # SYN-ACK
    return "Open"
elif response[TCP].flags == "RA":  # RST-ACK
    return "Closed"
```
- Checks TCP flags in response
- SYN-ACK = port open
- RST-ACK = port closed

**4. Connection Cleanup:**
```python
rst = IP(dst=target)/TCP(dport=port, flags="R")
sr1(rst, timeout=1, verbose=False)
```
- Sends RST to close half-open connection
- Important for responsible scanning

---

## 🎯 Practice Exercises

### Exercise 1: Modify Simple Ping
Add functionality to:
- Ping multiple hosts from a file
- Save results to CSV
- Show response times

### Exercise 2: Enhance Port Scanner
Add features:
- OS detection (via TTL analysis)
- Banner grabbing
- Output to JSON format

### Exercise 3: Advanced PCAP Analysis
Build a tool that:
- Extracts all URLs from HTTP traffic
- Identifies potential SQL injection in requests
- Detects suspicious user agents

### Exercise 4: Create New Tool
Build from scratch:
- DNS enumeration tool
- TCP traceroute
- Custom packet fuzzer

---

## 💡 Tips and Best Practices

### Coding Style
```python
# Good: Descriptive names
def scan_tcp_port(target, port):
    pass

# Bad: Unclear names
def sp(t, p):
    pass
```

### Error Handling
```python
# Always handle exceptions
try:
    packets = rdpcap(filename)
except FileNotFoundError:
    print(f"Error: {filename} not found")
    sys.exit(1)
```

### Performance
```python
# Disable verbose output for speed
conf.verb = 0

# Use timeouts
response = sr1(packet, timeout=1)

# Rate limit scans
time.sleep(0.1)
```

### Documentation
```python
def scan_port(target, port):
    """
    Scan a single TCP port using SYN scan

    Args:
        target (str): IP address or hostname
        port (int): Port number to scan

    Returns:
        str: "Open", "Closed", or "Filtered"
    """
    pass
```

---

## 📊 Example Outputs

### Port Scanner Output
```
==================================================
Scanning 192.168.1.1
==================================================

[*] Scanning port 22... Open
[*] Scanning port 80... Open
[*] Scanning port 443... Filtered
[*] Scanning port 8080... Closed

==================================================
SCAN SUMMARY
==================================================
Open ports (2): [22, 80]
Closed ports (1): 1
Filtered ports (1): 1
```

### PCAP Analyzer Output
```
======================================================================
PCAP ANALYSIS RESULTS
======================================================================

Total Packets: 156

Protocol Distribution:
  TCP         120 packets ( 76.9%)
  ICMP         24 packets ( 15.4%)
  UDP          12 packets (  7.7%)

Top 10 Destination Ports:
  80       (HTTP        )    45 packets
  443      (HTTPS       )    38 packets
  22       (SSH         )    20 packets
```

---

## 🔗 Related Resources

### Workshop Materials
- Main guide: `../scapy_workshop_guide.md`
- Use cases: `../scapy_use_cases.md`
- Instructor guide: `../scapy_workshop_instructor_guide.md`

### Official Documentation
- Scapy docs: https://scapy.readthedocs.io
- Scapy usage: https://scapy.readthedocs.io/en/latest/usage.html
- Scapy GitHub: https://github.com/secdev/scapy

### Additional Learning
- Black Hat Python book
- Violent Python book
- TryHackMe Scapy rooms
- HackTheBox network challenges

---

## 📝 Contributing

Found a bug or want to add a feature?
1. Test your changes thoroughly
2. Add comments and documentation
3. Update this README if needed
4. Share with the class!

---

## 📄 License

These scripts are for **educational use only**. Use responsibly and ethically.

---

**Happy Hacking! 🐍🔓**

*Always remember: With great power comes great responsibility.*
