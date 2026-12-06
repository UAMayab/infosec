# Scapy Workshop: Packet Crafting & Analysis
**Ethical Hacking Class - Interactive Packet Manipulation with Python**

---

## Table of Contents
1. [Introduction](#introduction)
2. [Prerequisites & Installation](#prerequisites--installation)
3. [Section A: Using Scapy from the Command Line (REPL)](#section-a-using-scapy-from-the-command-line-repl)
4. [Section B: Using Scapy as a Python Library](#section-b-using-scapy-as-a-python-library)
5. [Advanced Techniques](#advanced-techniques)
6. [Best Practices & Ethics](#best-practices--ethics)
7. [Quick Reference](#quick-reference)

---

## Introduction

### What is Scapy?
- **Interactive packet manipulation program** written in Python
- Can **craft, send, receive, and analyze** network packets
- More powerful than tcpdump for **active** network operations
- Supports hundreds of protocols and can easily extend with new ones
- Used for network discovery, attacks, testing, and troubleshooting

### Scapy vs tcpdump: Key Differences

| Feature | tcpdump | Scapy |
|---------|---------|-------|
| **Primary Use** | Passive packet capture | Active packet crafting & manipulation |
| **Interface** | Command-line only | REPL + Python library |
| **Packet Creation** | ❌ No | ✅ Yes - full control |
| **Protocol Support** | Pre-defined | Extensible, custom protocols |
| **Filtering** | BPF filters | Python logic + BPF |
| **Manipulation** | ❌ No | ✅ Yes - modify any field |
| **Learning Curve** | Moderate | Steeper (requires Python) |

**Analogy**: tcpdump is like a **camera** (captures what's there), Scapy is like **Photoshop + camera** (create, edit, analyze).

### Why Scapy for Ethical Hacking?
- **Reconnaissance**: Custom probes, OS fingerprinting
- **Exploitation**: Craft malformed packets, fuzzing
- **Post-Exploitation**: Tunnel traffic, create backdoors
- **Defense**: Test IDS/IPS, analyze malware traffic
- **Research**: Protocol analysis, security testing

### Building on tcpdump Knowledge
In the tcpdump workshop, you learned to:
- ✅ Capture and read network traffic (passive)
- ✅ Filter packets with BPF syntax
- ✅ Analyze packet headers and payloads

With Scapy, you'll now learn to:
- 🆕 **Craft custom packets** from scratch
- 🆕 **Modify and replay** captured traffic
- 🆕 **Automate** network operations with Python
- 🆕 **Test security** by sending malicious/malformed packets

### Legal & Ethical Considerations ⚖️
**CRITICAL**: Scapy can craft packets that:
- Disrupt network services (DoS)
- Exploit vulnerabilities
- Bypass security controls
- Violate computer fraud laws

**ONLY use Scapy on:**
- ✅ Networks you own
- ✅ Systems with explicit written authorization
- ✅ Isolated lab environments
- ✅ CTF/authorized training platforms

**Unauthorized use is ILLEGAL** under CFAA (US), Computer Misuse Act (UK), and similar laws worldwide.

---

## Prerequisites & Installation

### Python Knowledge Required
You should understand:
- Variables, data types (strings, integers, lists, dictionaries)
- Functions and loops (for, while)
- Basic OOP concepts (objects, methods)
- Import statements and modules

### Installation

#### Linux (Ubuntu/Debian)
```bash
# Update package list
sudo apt-get update

# Install Python 3 and pip
sudo apt-get install python3 python3-pip

# Install Scapy
sudo pip3 install scapy

# Verify installation
scapy -h
```

#### macOS
```bash
# Install via pip
pip3 install scapy

# Or via brew
brew install scapy
```

#### Verify Installation
```bash
# Check version
python3 -c "import scapy; print(scapy.__version__)"

# Launch interactive mode
sudo scapy
```

**Expected output:**
```
INFO: Can't import python-cryptography v1.7+. Disabled WEP decryption/encryption.
   (Encrypted 802.11 frames will not be decrypted)
WARNING: No route found for IPv6 destination :: (no default route?)
Welcome to Scapy (2.x.x)
>>>
```

### Optional Dependencies
```bash
# For advanced features
sudo apt-get install tcpdump graphviz imagemagick python3-pyx

# Python packages
pip3 install matplotlib pyx cryptography
```

---

## Section A: Using Scapy from the Command Line (REPL)

### What is the Scapy REPL?
- **REPL** = Read-Eval-Print Loop (interactive shell)
- Test commands immediately, see results instantly
- Great for learning, testing, and quick tasks
- Full Python interpreter with Scapy pre-loaded

### Starting Scapy Interactive Mode
```bash
# Must run with sudo for packet crafting
sudo scapy

# Or with Python
sudo python3 -c "from scapy.all import *; interact()"
```

### Basic REPL Commands

#### 1. **Getting Help**
```python
>>> help()              # General Scapy help
>>> ls()                # List available protocols
>>> ls(IP)              # Show IP layer fields
>>> ls(TCP)             # Show TCP layer fields
>>> lsc()               # List Scapy commands/functions
```

#### 2. **Exploring Protocols**
```python
>>> ls()
ARP        : ARP
BOOTP      : BOOTP
DNS        : DNS
Ether      : Ethernet
ICMP       : ICMP
IP         : IP
IPv6       : IPv6
TCP        : TCP
UDP        : UDP
...
```

```python
>>> ls(IP)
version    : BitField (4 bits)           = 4
ihl        : BitField (4 bits)           = None
tos        : XByteField                  = 0
len        : ShortField                  = None
id         : ShortField                  = 1
flags      : FlagsField (3 bits)         = <Flag 0 ()>
frag       : BitField (13 bits)          = 0
ttl        : ByteField                   = 64
proto      : ByteEnumField               = 0
chksum     : XShortField                 = None
src        : SourceIPField               = "127.0.0.1"
dst        : DestIPField                 = "127.0.0.1"
options    : PacketListField             = []
```

#### 3. **Creating Simple Packets**

**ICMP Ping Packet:**
```python
>>> packet = IP(dst="8.8.8.8")/ICMP()
>>> packet.show()
###[ IP ]###
  version   = 4
  ihl       = None
  tos       = 0x0
  len       = None
  id        = 1
  flags     =
  frag      = 0
  ttl       = 64
  proto     = icmp
  chksum    = None
  src       = 192.168.1.100
  dst       = 8.8.8.8
###[ ICMP ]###
     type      = echo-request
     code      = 0
     chksum    = None
     id        = 0x0
     seq       = 0x0
```

**Layer Stacking**: Use `/` operator to stack protocol layers:
```python
>>> Ether()/IP()/TCP()                    # Ethernet + IP + TCP
>>> IP(dst="1.1.1.1")/UDP(dport=53)       # IP + UDP (DNS query)
>>> IP()/TCP(dport=80, flags="S")         # TCP SYN packet
```

#### 4. **Sending Packets**

**send() - Layer 3 (IP)**
```python
>>> send(IP(dst="8.8.8.8")/ICMP())
.
Sent 1 packets.
```

**sendp() - Layer 2 (Ethernet)**
```python
>>> sendp(Ether()/IP(dst="8.8.8.8")/ICMP(), iface="eth0")
.
Sent 1 packets.
```

**sr() - Send and Receive (Layer 3)**
```python
>>> ans, unans = sr(IP(dst="8.8.8.8")/ICMP())
Begin emission:
Finished sending 1 packets.
*
Received 1 packets, got 1 answers, remaining 0 packets

>>> ans.show()
0000 IP / ICMP 192.168.1.100 > 8.8.8.8 echo-request 0 ==> IP / ICMP 8.8.8.8 > 192.168.1.100 echo-reply 0
```

**sr1() - Send and Receive 1 packet**
```python
>>> response = sr1(IP(dst="8.8.8.8")/ICMP())
Begin emission:
Finished sending 1 packets.
.*
Received 2 packets, got 1 answers, remaining 0 packets

>>> response.show()
###[ IP ]###
  version   = 4
  ihl       = 5
  tos       = 0x0
  len       = 28
  ...
###[ ICMP ]###
     type      = echo-reply
     code      = 0
     ...
```

#### 5. **Sniffing Packets**

**Basic Sniffing:**
```python
>>> sniff(count=5)
<Sniffed: TCP:3 UDP:1 ICMP:1 Other:0>
```

**With Callback Function:**
```python
>>> def packet_callback(pkt):
...     print(pkt.summary())
...
>>> sniff(prn=packet_callback, count=5)
Ether / IP / TCP 192.168.1.100:54321 > 93.184.216.34:http S
Ether / IP / TCP 93.184.216.34:http > 192.168.1.100:54321 SA
...
```

**With Filter (BPF):**
```python
>>> sniff(filter="tcp port 80", count=10)
```

**Store Packets:**
```python
>>> packets = sniff(count=10)
>>> packets[0].show()      # Show first packet
>>> packets.summary()       # Summary of all packets
```

#### 6. **Reading/Writing PCAP Files**

**Read from PCAP:**
```python
>>> pkts = rdpcap("/path/to/capture.pcap")
>>> len(pkts)
150
>>> pkts[0].show()
```

**Write to PCAP:**
```python
>>> packets = sniff(count=50)
>>> wrpcap("/tmp/capture.pcap", packets)
```

#### 7. **Practical REPL Examples**

**Example 1: TCP SYN Port Scan**
```python
>>> # Create SYN packets for ports 80, 443, 22
>>> ans, unans = sr(IP(dst="192.168.1.1")/TCP(dport=[80,443,22], flags="S"), timeout=2)
>>>
>>> # Show responses
>>> for sent, received in ans:
...     print(f"Port {sent.dport}: {received.sprintf('%TCP.flags%')}")
...
Port 80: SA
Port 443: SA
Port 22: RA
```
**Analysis**: SA (SYN-ACK) = open, RA (RST-ACK) = closed

**Example 2: ARP Scan (Who's on my network?)**
```python
>>> ans, unans = srp(Ether(dst="ff:ff:ff:ff:ff:ff")/ARP(pdst="192.168.1.0/24"), timeout=2)
>>>
>>> # Extract results
>>> for sent, received in ans:
...     print(f"{received.psrc} is at {received.hwsrc}")
...
192.168.1.1 is at 00:11:22:33:44:55
192.168.1.50 is at aa:bb:cc:dd:ee:ff
```

**Example 3: DNS Query**
```python
>>> response = sr1(IP(dst="8.8.8.8")/UDP(dport=53)/DNS(rd=1, qd=DNSQR(qname="google.com")))
>>> response[DNS].an.rdata
'142.250.185.142'
```

**Example 4: Traceroute**
```python
>>> ans, unans = sr(IP(dst="google.com", ttl=(1,30))/ICMP())
>>>
>>> for sent, received in ans:
...     print(f"{sent.ttl}: {received.src}")
...
1: 192.168.1.1
2: 10.0.0.1
3: 72.14.215.85
...
```

**Example 5: Read and Filter PCAP**
```python
>>> pkts = rdpcap("capture.pcap")
>>>
>>> # Filter HTTP traffic
>>> http_pkts = [pkt for pkt in pkts if TCP in pkt and pkt[TCP].dport == 80]
>>>
>>> # Show first HTTP packet
>>> http_pkts[0].show()
```

### REPL Tips & Tricks

#### Tab Completion
```python
>>> IP(<TAB>        # Shows available parameters
>>> packet.<TAB>    # Shows available methods
```

#### View Packet in Different Formats
```python
>>> packet = IP(dst="1.1.1.1")/ICMP()
>>> packet.show()              # Detailed view
>>> packet.summary()           # One-line summary
>>> hexdump(packet)            # Hexdump
>>> ls(packet)                 # Show fields
>>> packet.command()           # Show how to recreate packet
```

#### Accessing Packet Fields
```python
>>> packet = IP(dst="8.8.8.8")/TCP(dport=80)
>>> packet[IP].dst             # Access IP destination
'8.8.8.8'
>>> packet[TCP].dport          # Access TCP port
80
>>> packet.haslayer(TCP)       # Check if layer exists
True
```

#### Modifying Packets
```python
>>> packet = IP(dst="8.8.8.8")/ICMP()
>>> packet[IP].ttl = 10        # Change TTL
>>> packet.dst = "1.1.1.1"     # Change destination
>>> packet.show()
```

---

## Section B: Using Scapy as a Python Library

### Why Use Scapy in Python Scripts?
- **Automation**: Repeat operations, scan multiple hosts
- **Complex Logic**: Conditionals, loops, data processing
- **Integration**: Combine with other Python libraries
- **Scalability**: Process large datasets, parallel operations
- **Persistence**: Save results, log activities

### Basic Python Script Structure

**Template:**
```python
#!/usr/bin/env python3
"""
Script description here
"""

from scapy.all import *

def main():
    # Your Scapy code here
    pass

if __name__ == "__main__":
    main()
```

### Import Methods

**Import Everything (Quick & Dirty):**
```python
from scapy.all import *
```

**Import Specific Components (Recommended for Production):**
```python
from scapy.all import IP, TCP, ICMP, sr1, send, sniff
from scapy.layers.http import HTTPRequest
from scapy.layers.dns import DNS, DNSQR
```

### Script Examples

#### Example 1: Simple ICMP Ping Script

```python
#!/usr/bin/env python3
"""Simple ICMP ping using Scapy"""

from scapy.all import IP, ICMP, sr1
import sys

def ping(target):
    """Send ICMP echo request and return result"""
    # Create ICMP echo request packet
    packet = IP(dst=target)/ICMP()

    # Send packet and wait for response (timeout 2 seconds)
    response = sr1(packet, timeout=2, verbose=False)

    if response:
        print(f"✓ {target} is UP (TTL: {response.ttl})")
        return True
    else:
        print(f"✗ {target} is DOWN")
        return False

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 ping.py <target>")
        sys.exit(1)

    target = sys.argv[1]
    ping(target)

if __name__ == "__main__":
    main()
```

**Usage:**
```bash
sudo python3 ping.py 8.8.8.8
```

#### Example 2: TCP Port Scanner

```python
#!/usr/bin/env python3
"""TCP SYN Port Scanner"""

from scapy.all import IP, TCP, sr1, conf
import sys

# Disable verbose output
conf.verb = 0

def scan_port(target, port):
    """Scan a single port using TCP SYN"""
    # Create SYN packet
    syn_packet = IP(dst=target)/TCP(dport=port, flags="S")

    # Send and wait for response
    response = sr1(syn_packet, timeout=1, verbose=False)

    if response is None:
        return "Filtered"
    elif response.haslayer(TCP):
        if response[TCP].flags == "SA":  # SYN-ACK
            # Send RST to close connection
            rst_packet = IP(dst=target)/TCP(dport=port, flags="R")
            send(rst_packet, verbose=False)
            return "Open"
        elif response[TCP].flags == "RA":  # RST-ACK
            return "Closed"
    return "Unknown"

def main():
    if len(sys.argv) != 3:
        print("Usage: python3 port_scanner.py <target> <port>")
        sys.exit(1)

    target = sys.argv[1]
    port = int(sys.argv[2])

    print(f"Scanning {target}:{port}...")
    result = scan_port(target, port)
    print(f"Port {port}: {result}")

if __name__ == "__main__":
    main()
```

**Usage:**
```bash
sudo python3 port_scanner.py 192.168.1.1 80
```

#### Example 3: Multiple Port Scanner with Progress

```python
#!/usr/bin/env python3
"""Scan multiple ports on a target"""

from scapy.all import IP, TCP, sr, conf
import sys

conf.verb = 0

def scan_ports(target, ports):
    """Scan multiple ports efficiently"""
    # Create list of SYN packets
    packets = [IP(dst=target)/TCP(dport=port, flags="S") for port in ports]

    # Send all packets at once and collect responses
    print(f"Scanning {len(ports)} ports on {target}...")
    answered, unanswered = sr(packets, timeout=2, verbose=False)

    # Process results
    open_ports = []
    for sent, received in answered:
        if received.haslayer(TCP) and received[TCP].flags == "SA":
            open_ports.append(sent[TCP].dport)

    return open_ports

def main():
    if len(sys.argv) < 3:
        print("Usage: python3 multi_port_scanner.py <target> <port1> <port2> ...")
        print("Example: python3 multi_port_scanner.py 192.168.1.1 80 443 22 21 25")
        sys.exit(1)

    target = sys.argv[1]
    ports = [int(p) for p in sys.argv[2:]]

    open_ports = scan_ports(target, ports)

    print(f"\n{'='*40}")
    print(f"Scan Results for {target}")
    print(f"{'='*40}")
    print(f"Open ports: {open_ports if open_ports else 'None'}")
    print(f"Closed/Filtered: {len(ports) - len(open_ports)}")

if __name__ == "__main__":
    main()
```

#### Example 4: Packet Sniffer with Analysis

```python
#!/usr/bin/env python3
"""Simple packet sniffer with real-time analysis"""

from scapy.all import sniff, IP, TCP, UDP, ICMP, Raw
from collections import defaultdict
import signal
import sys

# Statistics dictionary
stats = defaultdict(int)

def signal_handler(sig, frame):
    """Handle Ctrl+C gracefully"""
    print("\n\n" + "="*50)
    print("CAPTURE STATISTICS")
    print("="*50)
    for key, value in sorted(stats.items()):
        print(f"{key}: {value}")
    sys.exit(0)

def packet_callback(packet):
    """Process each captured packet"""
    # Count by protocol
    if packet.haslayer(TCP):
        stats['TCP'] += 1
        if packet.haslayer(Raw):
            # Check for HTTP
            payload = str(packet[Raw].load)
            if 'HTTP' in payload:
                stats['HTTP'] += 1
    elif packet.haslayer(UDP):
        stats['UDP'] += 1
    elif packet.haslayer(ICMP):
        stats['ICMP'] += 1
    else:
        stats['Other'] += 1

    # Count total
    stats['Total Packets'] += 1

    # Print summary
    print(f"[{stats['Total Packets']}] {packet.summary()}")

def main():
    print("Starting packet capture... (Press Ctrl+C to stop)")
    print("="*50)

    # Register signal handler for Ctrl+C
    signal.signal(signal.SIGINT, signal_handler)

    # Start sniffing
    sniff(prn=packet_callback, store=False)

if __name__ == "__main__":
    main()
```

**Usage:**
```bash
sudo python3 sniffer.py
```

#### Example 5: ARP Scanner (Network Discovery)

```python
#!/usr/bin/env python3
"""ARP Scanner - Discover hosts on local network"""

from scapy.all import Ether, ARP, srp, conf
import sys

conf.verb = 0

def arp_scan(network):
    """Scan network using ARP requests"""
    # Create ARP request for entire subnet
    arp_request = Ether(dst="ff:ff:ff:ff:ff:ff")/ARP(pdst=network)

    # Send and capture responses
    print(f"Scanning {network}...")
    answered, unanswered = srp(arp_request, timeout=2, verbose=False)

    # Process results
    hosts = []
    for sent, received in answered:
        hosts.append({
            'ip': received.psrc,
            'mac': received.hwsrc
        })

    return hosts

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 arp_scanner.py <network>")
        print("Example: python3 arp_scanner.py 192.168.1.0/24")
        sys.exit(1)

    network = sys.argv[1]
    hosts = arp_scan(network)

    print(f"\n{'='*60}")
    print(f"Discovered Hosts on {network}")
    print(f"{'='*60}")
    print(f"{'IP Address':<20} {'MAC Address':<20}")
    print("-"*60)

    for host in hosts:
        print(f"{host['ip']:<20} {host['mac']:<20}")

    print(f"\nTotal hosts found: {len(hosts)}")

if __name__ == "__main__":
    main()
```

#### Example 6: DNS Query Script

```python
#!/usr/bin/env python3
"""DNS Query using Scapy"""

from scapy.all import IP, UDP, DNS, DNSQR, sr1
import sys

def dns_query(domain, dns_server="8.8.8.8"):
    """Perform DNS query and return result"""
    # Create DNS query packet
    dns_request = IP(dst=dns_server)/UDP(dport=53)/DNS(rd=1, qd=DNSQR(qname=domain))

    # Send and wait for response
    response = sr1(dns_request, timeout=2, verbose=False)

    if response and response.haslayer(DNS):
        # Extract answer
        if response[DNS].ancount > 0:
            return response[DNS].an.rdata

    return None

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 dns_query.py <domain>")
        sys.exit(1)

    domain = sys.argv[1]

    print(f"Querying {domain}...")
    ip = dns_query(domain)

    if ip:
        print(f"{domain} resolves to {ip}")
    else:
        print(f"Could not resolve {domain}")

if __name__ == "__main__":
    main()
```

#### Example 7: PCAP Analysis Script

```python
#!/usr/bin/env python3
"""Analyze PCAP file and extract statistics"""

from scapy.all import rdpcap, IP, TCP, UDP, ICMP
from collections import Counter
import sys

def analyze_pcap(filename):
    """Analyze PCAP file and return statistics"""
    print(f"Reading {filename}...")
    packets = rdpcap(filename)

    stats = {
        'total': len(packets),
        'protocols': Counter(),
        'src_ips': Counter(),
        'dst_ips': Counter(),
        'ports': Counter()
    }

    for pkt in packets:
        # Count protocols
        if pkt.haslayer(TCP):
            stats['protocols']['TCP'] += 1
            stats['ports'][pkt[TCP].dport] += 1
        elif pkt.haslayer(UDP):
            stats['protocols']['UDP'] += 1
            stats['ports'][pkt[UDP].dport] += 1
        elif pkt.haslayer(ICMP):
            stats['protocols']['ICMP'] += 1

        # Count IPs
        if pkt.haslayer(IP):
            stats['src_ips'][pkt[IP].src] += 1
            stats['dst_ips'][pkt[IP].dst] += 1

    return stats

def print_stats(stats):
    """Print statistics in readable format"""
    print(f"\n{'='*60}")
    print("PCAP ANALYSIS RESULTS")
    print(f"{'='*60}")

    print(f"\nTotal Packets: {stats['total']}")

    print(f"\nProtocol Distribution:")
    for proto, count in stats['protocols'].most_common():
        print(f"  {proto}: {count}")

    print(f"\nTop 5 Source IPs:")
    for ip, count in stats['src_ips'].most_common(5):
        print(f"  {ip}: {count} packets")

    print(f"\nTop 5 Destination IPs:")
    for ip, count in stats['dst_ips'].most_common(5):
        print(f"  {ip}: {count} packets")

    print(f"\nTop 10 Destination Ports:")
    for port, count in stats['ports'].most_common(10):
        print(f"  {port}: {count} packets")

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 pcap_analyzer.py <pcap_file>")
        sys.exit(1)

    filename = sys.argv[1]
    stats = analyze_pcap(filename)
    print_stats(stats)

if __name__ == "__main__":
    main()
```

### Working with Threads (Advanced)

**Concurrent Port Scanning:**
```python
#!/usr/bin/env python3
"""Threaded port scanner for faster results"""

from scapy.all import IP, TCP, sr1, conf
from concurrent.futures import ThreadPoolExecutor
import sys

conf.verb = 0

def scan_port(target, port):
    """Scan single port"""
    syn = IP(dst=target)/TCP(dport=port, flags="S")
    response = sr1(syn, timeout=1, verbose=False)

    if response and response.haslayer(TCP):
        if response[TCP].flags == "SA":
            return port, "Open"

    return port, "Closed"

def main():
    if len(sys.argv) < 3:
        print("Usage: python3 threaded_scanner.py <target> <port1> <port2> ...")
        sys.exit(1)

    target = sys.argv[1]
    ports = [int(p) for p in sys.argv[2:]]

    print(f"Scanning {len(ports)} ports on {target} (threaded)...")

    # Use thread pool for concurrent scanning
    with ThreadPoolExecutor(max_workers=10) as executor:
        results = executor.map(lambda p: scan_port(target, p), ports)

    # Display results
    open_ports = [port for port, status in results if status == "Open"]
    print(f"\nOpen ports: {open_ports}")

if __name__ == "__main__":
    main()
```

---

## Advanced Techniques

### 1. Packet Crafting - Custom Fields

```python
# Malformed packet (TTL=0)
bad_packet = IP(dst="192.168.1.1", ttl=0)/ICMP()

# TCP with specific flags
syn_ack = IP(dst="192.168.1.1")/TCP(dport=80, flags="SA")

# Set all TCP flags
xmas_scan = IP(dst="192.168.1.1")/TCP(dport=80, flags="FPU")

# Large packet (potential buffer overflow test)
large = IP(dst="192.168.1.1")/ICMP()/"A"*65000
```

### 2. Packet Fragmentation

```python
# Fragment IP packet
packet = IP(dst="192.168.1.1")/ICMP()/"X"*1500
frags = fragment(packet, fragsize=800)

# Send fragments
for frag in frags:
    send(frag)
```

### 3. TCP Session Hijacking (Lab Only!)

```python
# Capture session
packets = sniff(filter="tcp and host 192.168.1.50", count=10)

# Extract sequence numbers from legitimate session
seq = packets[5][TCP].seq
ack = packets[5][TCP].ack

# Craft packet that appears to be from legitimate source
hijack = IP(src="192.168.1.50", dst="192.168.1.100")/\
         TCP(sport=packets[5][TCP].sport, dport=packets[5][TCP].dport,
             seq=seq, ack=ack, flags="PA")/\
         "INJECTED DATA"

send(hijack)
```

### 4. Custom Protocol Dissector

```python
from scapy.all import *

class MyProtocol(Packet):
    name = "MyProtocol"
    fields_desc = [
        ByteField("version", 1),
        ByteField("type", 0),
        ShortField("length", None),
        StrLenField("data", "", length_from=lambda pkt: pkt.length)
    ]

# Bind to specific port
bind_layers(TCP, MyProtocol, dport=9999)
```

### 5. Packet Modification and Replay

```python
# Read PCAP
packets = rdpcap("capture.pcap")

# Modify packets
for pkt in packets:
    if pkt.haslayer(IP):
        pkt[IP].src = "10.0.0.1"    # Change source IP
        pkt[IP].ttl = 128           # Change TTL
        del pkt[IP].chksum          # Recalculate checksum

        if pkt.haslayer(TCP):
            del pkt[TCP].chksum     # Recalculate TCP checksum

# Send modified packets
send(packets)

# Or write to new PCAP
wrpcap("modified.pcap", packets)
```

### 6. Fuzzing

```python
# Fuzz specific fields
packet = IP(dst="192.168.1.1")/TCP(dport=80)

# Create variations
fuzzed = fuzz(packet)
send(fuzzed)

# Manual fuzzing
for i in range(256):
    send(IP(dst="192.168.1.1")/TCP(dport=80, flags=i))
```

---

## Best Practices & Ethics

### Security Guidelines

**✅ DO:**
- Test only on networks/systems you own or have written authorization
- Use isolated lab environments for testing attacks
- Document all activities for legal protection
- Respect rate limits to avoid disrupting services
- Clean up after testing (close connections, remove test data)

**❌ DON'T:**
- Scan networks without permission
- Use Scapy to launch DoS attacks
- Intercept or modify traffic on production networks
- Use in CTF competitions without reading rules
- Distribute malicious scripts without educational context

### Code Best Practices

**1. Handle Errors:**
```python
try:
    response = sr1(IP(dst=target)/ICMP(), timeout=2)
    if response:
        print("Success")
except Exception as e:
    print(f"Error: {e}")
```

**2. Suppress Verbose Output:**
```python
from scapy.all import conf
conf.verb = 0  # Global suppression
```

**3. Close Connections Properly:**
```python
# After SYN-ACK response, send RST
if response[TCP].flags == "SA":
    rst = IP(dst=target)/TCP(dport=port, flags="R")
    send(rst, verbose=False)
```

**4. Use Timeouts:**
```python
# Always set reasonable timeouts
response = sr1(packet, timeout=2, verbose=False)
```

**5. Validate Input:**
```python
import ipaddress

def is_valid_ip(ip):
    try:
        ipaddress.ip_address(ip)
        return True
    except ValueError:
        return False
```

---

## Quick Reference

### Common Scapy Functions

| Function | Description | Example |
|----------|-------------|---------|
| `send()` | Send packets at layer 3 (IP) | `send(IP(dst="1.1.1.1")/ICMP())` |
| `sendp()` | Send packets at layer 2 (Ethernet) | `sendp(Ether()/IP()/TCP())` |
| `sr()` | Send and receive packets | `ans, unans = sr(IP(dst="1.1.1.1")/ICMP())` |
| `sr1()` | Send and receive 1 packet | `r = sr1(IP(dst="1.1.1.1")/ICMP())` |
| `srp()` | Send/receive at layer 2 | `ans, unans = srp(Ether()/ARP(pdst="192.168.1.0/24"))` |
| `sniff()` | Capture packets | `pkts = sniff(count=10, filter="tcp")` |
| `rdpcap()` | Read PCAP file | `pkts = rdpcap("file.pcap")` |
| `wrpcap()` | Write PCAP file | `wrpcap("file.pcap", packets)` |
| `ls()` | List protocols/fields | `ls(IP)`, `ls()` |
| `fuzz()` | Fuzz packet fields | `send(fuzz(IP()/TCP()))` |

### Layer Protocols

```python
Ether()     # Ethernet
Dot1Q()     # VLAN
ARP()       # ARP
IP()        # IPv4
IPv6()      # IPv6
ICMP()      # ICMP
TCP()       # TCP
UDP()       # UDP
DNS()       # DNS
DHCP()      # DHCP
HTTP()      # HTTP (requires scapy-http)
```

### TCP Flags

```python
flags="S"       # SYN
flags="A"       # ACK
flags="SA"      # SYN-ACK
flags="F"       # FIN
flags="R"       # RST
flags="P"       # PSH
flags="FPU"     # Xmas scan (FIN, PSH, URG)
```

### Packet Field Access

```python
packet = IP(dst="1.1.1.1")/TCP(dport=80)

# Access fields
packet[IP].dst
packet[TCP].dport
packet.dst          # Shortcut for top layer

# Check layer existence
packet.haslayer(TCP)

# Get layer
packet.getlayer(TCP)

# Modify
packet[IP].ttl = 64

# Display
packet.show()
packet.summary()
hexdump(packet)
```

---

## Practice Exercises

### Beginner
1. Use REPL to create and send an ICMP ping to 8.8.8.8
2. Sniff 10 packets and print their summaries
3. Create a TCP SYN packet to port 443
4. Read a PCAP file and count total packets

### Intermediate
5. Write a script to ping multiple hosts from a list
6. Create a TCP port scanner for ports 20-100
7. Perform an ARP scan on your local network
8. Sniff HTTP traffic and extract request URLs

### Advanced
9. Implement a SYN flood detector
10. Create a custom packet with specific TCP options
11. Write a packet replay tool that modifies source IPs
12. Build a simple IDS that alerts on port scans

---

## Summary

### Key Takeaways

**Section A: REPL**
- ✅ Interactive testing and learning
- ✅ Quick packet crafting and sending
- ✅ Immediate feedback and experimentation
- ✅ Great for prototyping and debugging

**Section B: Python Library**
- ✅ Automation and scripting
- ✅ Complex logic and data processing
- ✅ Integration with other tools
- ✅ Production-ready security tools

### Scapy vs tcpdump

| Task | tcpdump | Scapy |
|------|---------|-------|
| Capture traffic | ✅ Better (faster, BPF) | ✅ Good |
| Analyze PCAPs | ✅ Good | ✅ Better (Python) |
| Craft packets | ❌ No | ✅ Yes |
| Automation | ❌ Limited | ✅ Full Python |
| Learning curve | Moderate | Steeper |

**Use tcpdump for**: Passive monitoring, fast captures, system administration
**Use Scapy for**: Packet crafting, active testing, custom tools, research

---

**Next Steps:**
1. Complete the three use cases in `scapy_use_cases.md`
2. Practice in isolated lab environment
3. Build your own custom security tools
4. Integrate Scapy with other Python libraries (requests, paramiko, etc.)

**Happy Packet Crafting! 🐍📡**

*Remember: Always obtain authorization before using Scapy on networks you don't own.*
