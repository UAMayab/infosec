# Scapy Workshop: Practical Use Cases
**Three Real-World Scenarios with Interactive and Scripted Solutions**

---

## Use Case 1: Incident Response - Detecting and Analyzing Port Scans

### Scenario Background
Building on the tcpdump workshop, you previously learned to **detect** port scans passively. Now as a security analyst, you need to:
- **Actively test** your detection capabilities
- **Simulate** attacks to train your IDS
- **Analyze** scanning patterns in captured traffic
- **Generate** IOCs (Indicators of Compromise) for threat intelligence

Your web server (192.168.10.50) has been receiving suspicious connection attempts. You need to:
1. Capture and analyze the scanning pattern
2. Determine the type of scan being used
3. Create a tool to detect similar scans in the future
4. Test your IDS by simulating the same attack

### Learning Objectives
- Use Scapy to detect port scans from PCAP files
- Craft custom port scan packets for testing
- Analyze scanning patterns programmatically
- Build an active port scan detector

---

## Solution A: Using Scapy REPL

### Step 1: Load and Analyze Captured Traffic

```python
>>> # Start Scapy
>>> sudo scapy

>>> # Load PCAP from tcpdump workshop
>>> packets = rdpcap("sample_pcaps/01_port_scan.pcap")
>>> len(packets)
156

>>> # Quick summary
>>> packets.summary()
Ether / IP / TCP 203.0.113.45:54321 > 192.168.10.50:80 S
Ether / IP / TCP 203.0.113.45:54322 > 192.168.10.50:22 S
Ether / IP / TCP 203.0.113.45:54323 > 192.168.10.50:443 S
...
```

### Step 2: Filter for SYN Packets (Scan Indicators)

```python
>>> # Extract only SYN packets
>>> syn_packets = [pkt for pkt in packets if TCP in pkt and pkt[TCP].flags == "S"]
>>> len(syn_packets)
12

>>> # Show first SYN packet details
>>> syn_packets[0].show()
###[ Ethernet ]###
  dst       = 00:0c:29:3a:2e:8c
  src       = 00:11:22:33:44:55
###[ IP ]###
  src       = 203.0.113.45
  dst       = 192.168.10.50
###[ TCP ]###
  sport     = 54321
  dport     = 80
  flags     = S
  ...
```

### Step 3: Extract Targeted Ports

```python
>>> # Get all ports being scanned
>>> scanned_ports = [pkt[TCP].dport for pkt in syn_packets]
>>> scanned_ports
[80, 22, 443, 21, 23, 25, 110, 143, 3306, 3389, 8080, 8443]

>>> # Count unique ports
>>> set(scanned_ports)
{21, 22, 23, 25, 80, 110, 143, 443, 3306, 3389, 8080, 8443}

>>> # Most common ports
>>> from collections import Counter
>>> Counter(scanned_ports).most_common()
[(80, 1), (22, 1), (443, 1), ...]
```

### Step 4: Identify Scanning Pattern

```python
>>> # Analyze timing between packets
>>> times = [float(pkt.time) for pkt in syn_packets]
>>> intervals = [times[i+1] - times[i] for i in range(len(times)-1)]
>>>
>>> # Average interval
>>> avg_interval = sum(intervals) / len(intervals)
>>> print(f"Average time between probes: {avg_interval:.3f} seconds")
Average time between probes: 0.100 seconds

>>> # This indicates automated scanning (very consistent timing)
```

### Step 5: Check for Responses (Identify Open Ports)

```python
>>> # Find SYN-ACK responses from server
>>> responses = [pkt for pkt in packets if TCP in pkt and pkt[TCP].flags == "SA"]
>>> open_ports = [pkt[TCP].sport for pkt in responses]
>>> print(f"Open ports: {open_ports}")
Open ports: [80, 22, 443]
```

### Step 6: Simulate the Same Scan (Testing)

```python
>>> # Replicate the scan pattern we detected
>>> target = "192.168.10.50"
>>> ports = [80, 22, 443, 21, 23, 25, 110, 143]
>>>
>>> # Create SYN packets
>>> syn_packets = [IP(dst=target)/TCP(dport=port, flags="S") for port in ports]
>>>
>>> # Send and collect responses
>>> ans, unans = sr(syn_packets, timeout=2)
>>>
>>> # Analyze results
>>> for sent, received in ans:
...     if received[TCP].flags == "SA":
...         print(f"Port {sent[TCP].dport}: OPEN")
...     elif received[TCP].flags == "RA":
...         print(f"Port {sent[TCP].dport}: CLOSED")
...
Port 80: OPEN
Port 22: OPEN
Port 443: OPEN
Port 21: CLOSED
Port 23: CLOSED
...
```

---

## Solution B: Using Scapy as Python Library

### Script 1: Port Scan Detector

```python
#!/usr/bin/env python3
"""
Port Scan Detector - Analyze PCAP for scanning activity
"""

from scapy.all import rdpcap, TCP, IP
from collections import Counter, defaultdict
from datetime import datetime
import sys

def analyze_port_scan(pcap_file, threshold=10):
    """
    Detect port scan patterns in PCAP file
    threshold: Number of different ports that indicates a scan
    """
    print(f"[*] Analyzing {pcap_file}...")
    packets = rdpcap(pcap_file)

    # Track connections by source IP
    connections = defaultdict(lambda: {
        'ports': set(),
        'timestamps': [],
        'syn_packets': []
    })

    for pkt in packets:
        if TCP in pkt and IP in pkt:
            # Check for SYN packets (connection attempts)
            if pkt[TCP].flags == "S":
                src_ip = pkt[IP].src
                dst_port = pkt[TCP].dport
                timestamp = float(pkt.time)

                connections[src_ip]['ports'].add(dst_port)
                connections[src_ip]['timestamps'].append(timestamp)
                connections[src_ip]['syn_packets'].append(pkt)

    # Identify scanners
    print(f"\n{'='*70}")
    print("PORT SCAN DETECTION RESULTS")
    print(f"{'='*70}\n")

    scanners = []
    for src_ip, data in connections.items():
        num_ports = len(data['ports'])

        if num_ports >= threshold:
            scanners.append(src_ip)

            # Calculate scan rate
            if len(data['timestamps']) > 1:
                duration = data['timestamps'][-1] - data['timestamps'][0]
                rate = len(data['timestamps']) / duration if duration > 0 else 0
            else:
                rate = 0

            print(f"🚨 SCANNER DETECTED: {src_ip}")
            print(f"   └─ Ports scanned: {num_ports}")
            print(f"   └─ Ports: {sorted(list(data['ports']))}")
            print(f"   └─ Scan rate: {rate:.2f} packets/second")
            print(f"   └─ Duration: {duration:.2f} seconds")

            # Identify scan type
            scan_type = identify_scan_type(data['syn_packets'])
            print(f"   └─ Scan type: {scan_type}\n")

    if not scanners:
        print("✓ No port scan activity detected.\n")

    return scanners

def identify_scan_type(packets):
    """Identify the type of port scan"""
    if not packets:
        return "Unknown"

    # Check TCP flags patterns
    first_pkt = packets[0]

    if first_pkt[TCP].flags == "S":
        return "TCP SYN Scan (Stealth)"
    elif first_pkt[TCP].flags == "":
        return "TCP NULL Scan"
    elif first_pkt[TCP].flags == "FPU":
        return "TCP Xmas Scan"
    else:
        return f"Custom Scan (Flags: {first_pkt[TCP].flags})"

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 port_scan_detector.py <pcap_file>")
        print("Example: python3 port_scan_detector.py captured_traffic.pcap")
        sys.exit(1)

    pcap_file = sys.argv[1]
    scanners = analyze_port_scan(pcap_file, threshold=5)

    # Generate IOCs
    if scanners:
        print(f"{'='*70}")
        print("INDICATORS OF COMPROMISE (IOCs)")
        print(f"{'='*70}")
        for ip in scanners:
            print(f"IP: {ip}")
        print()

if __name__ == "__main__":
    main()
```

### Script 2: Active Port Scanner (For Testing)

```python
#!/usr/bin/env python3
"""
TCP SYN Port Scanner - Test your network security
"""

from scapy.all import IP, TCP, sr, conf
import sys
import time

conf.verb = 0

def syn_scan(target, ports, delay=0.1):
    """
    Perform TCP SYN scan
    delay: Time between packets (avoid detection/overload)
    """
    results = {'open': [], 'closed': [], 'filtered': []}

    print(f"[*] Scanning {target}...")
    print(f"[*] Ports: {ports}")
    print(f"[*] Delay: {delay}s between packets\n")

    for port in ports:
        # Create SYN packet
        syn_packet = IP(dst=target)/TCP(dport=port, flags="S")

        # Send and wait for response
        response = sr(syn_packet, timeout=2, verbose=False)[0]

        if response:
            received = response[0][1]

            if received.haslayer(TCP):
                if received[TCP].flags == "SA":  # SYN-ACK
                    results['open'].append(port)
                    print(f"[+] Port {port}: OPEN")

                    # Send RST to close connection
                    rst = IP(dst=target)/TCP(dport=port, flags="R")
                    sr(rst, timeout=1, verbose=False)

                elif received[TCP].flags == "RA":  # RST-ACK
                    results['closed'].append(port)
                    print(f"[-] Port {port}: CLOSED")
        else:
            results['filtered'].append(port)
            print(f"[?] Port {port}: FILTERED")

        # Delay between probes
        time.sleep(delay)

    return results

def print_summary(results):
    """Print scan summary"""
    print(f"\n{'='*50}")
    print("SCAN SUMMARY")
    print(f"{'='*50}")
    print(f"Open ports: {len(results['open'])}")
    if results['open']:
        print(f"  └─ {results['open']}")
    print(f"Closed ports: {len(results['closed'])}")
    print(f"Filtered ports: {len(results['filtered'])}")
    if results['filtered']:
        print(f"  └─ {results['filtered']}")

def main():
    if len(sys.argv) < 3:
        print("Usage: python3 port_scanner.py <target> <ports>")
        print("Example: python3 port_scanner.py 192.168.1.1 22,80,443")
        print("Example: python3 port_scanner.py 192.168.1.1 1-1000")
        sys.exit(1)

    target = sys.argv[1]
    port_arg = sys.argv[2]

    # Parse ports
    if ',' in port_arg:
        ports = [int(p.strip()) for p in port_arg.split(',')]
    elif '-' in port_arg:
        start, end = map(int, port_arg.split('-'))
        ports = list(range(start, end + 1))
    else:
        ports = [int(port_arg)]

    # Perform scan
    results = syn_scan(target, ports)
    print_summary(results)

if __name__ == "__main__":
    main()
```

---

## Use Case 2: Penetration Testing - Packet Crafting and Traffic Analysis

### Scenario Background
You're conducting an authorized penetration test on a web application at 192.168.20.100. In the tcpdump workshop, you learned to **capture** and **analyze** your attack traffic. Now with Scapy, you'll:
- **Craft** custom attack payloads
- **Test** application responses to malformed packets
- **Analyze** captured traffic programmatically
- **Extract** sensitive data more efficiently
- **Automate** repetitive testing tasks

### Learning Objectives
- Craft HTTP packets manually with Scapy
- Extract credentials from PCAPs programmatically
- Test for protocol vulnerabilities
- Automate web application testing

---

## Solution A: Using Scapy REPL

### Step 1: Craft Custom HTTP Request

```python
>>> # Create HTTP GET request manually
>>> http_get = 'GET / HTTP/1.1\r\nHost: 192.168.20.100\r\n\r\n'
>>> packet = IP(dst="192.168.20.100")/TCP(dport=80, flags="PA")/http_get
>>>
>>> # Send and capture response
>>> response = sr1(packet, timeout=2)
>>> if response and response.haslayer(Raw):
...     print(response[Raw].load.decode())
...
HTTP/1.1 200 OK
Content-Type: text/html
...
```

### Step 2: Test SQL Injection via Packet Crafting

```python
>>> # Craft HTTP request with SQLi payload
>>> sqli_payload = "GET /products?id=1' OR '1'='1 HTTP/1.1\r\n"
>>> sqli_payload += "Host: 192.168.20.100\r\n\r\n"
>>>
>>> packet = IP(dst="192.168.20.100")/TCP(dport=80, flags="PA")/sqli_payload
>>> response = sr1(packet, timeout=2)
>>>
>>> # Check response
>>> if response and Raw in response:
...     if b"error" in response[Raw].load.lower():
...         print("🚨 Potential SQL Injection Vulnerability!")
```

### Step 3: Analyze Captured Traffic for Credentials

```python
>>> # Load PCAP from pentest
>>> packets = rdpcap("sample_pcaps/02_http_credentials.pcap")
>>>
>>> # Find HTTP POST requests
>>> http_posts = []
>>> for pkt in packets:
...     if TCP in pkt and Raw in pkt:
...         payload = pkt[Raw].load
...         if b"POST" in payload:
...             http_posts.append(pkt)
...
>>> len(http_posts)
2

>>> # Extract credentials from POST data
>>> for pkt in http_posts:
...     payload = pkt[Raw].load.decode(errors='ignore')
...     if "username=" in payload and "password=" in payload:
...         print("🚨 CLEARTEXT CREDENTIALS FOUND:")
...         print(payload)
...
🚨 CLEARTEXT CREDENTIALS FOUND:
POST /login.php HTTP/1.1
...
username=admin&password=Password123!
```

### Step 4: Extract Session Cookies

```python
>>> # Find Set-Cookie headers
>>> for pkt in packets:
...     if TCP in pkt and Raw in pkt:
...         payload = pkt[Raw].load.decode(errors='ignore')
...         if "Set-Cookie:" in payload:
...             # Extract cookie
...             lines = payload.split('\r\n')
...             for line in lines:
...                 if line.startswith("Set-Cookie:"):
...                     print(f"Cookie: {line}")
...
Cookie: Set-Cookie: PHPSESSID=a1b2c3d4e5f6g7h8; path=/
```

### Step 5: Fuzz Application with Malformed Packets

```python
>>> # Test various TCP window sizes
>>> for win_size in [0, 1, 100, 65535]:
...     pkt = IP(dst="192.168.20.100")/TCP(dport=80, flags="S", window=win_size)
...     response = sr1(pkt, timeout=1, verbose=False)
...     if response:
...         print(f"Window {win_size}: {response[TCP].flags}")
...
Window 0: SA
Window 1: SA
Window 100: SA
Window 65535: SA

>>> # Test IP fragment offset
>>> frag_pkt = IP(dst="192.168.20.100", frag=8191)/ICMP()
>>> send(frag_pkt)
```

---

## Solution B: Using Scapy as Python Library

### Script 1: Credential Extractor

```python
#!/usr/bin/env python3
"""
Extract credentials from PCAP files
"""

from scapy.all import rdpcap, TCP, Raw
import re
import sys

def extract_credentials(pcap_file):
    """Extract usernames and passwords from HTTP traffic"""
    print(f"[*] Analyzing {pcap_file} for credentials...")
    packets = rdpcap(pcap_file)

    credentials = []

    for pkt in packets:
        if TCP in pkt and Raw in pkt:
            try:
                payload = pkt[Raw].load.decode('utf-8', errors='ignore')

                # Check for POST requests with credentials
                if "POST" in payload:
                    # Look for common credential patterns
                    user_match = re.search(r'(?:username|user|email)=([^&\s]+)', payload, re.IGNORECASE)
                    pass_match = re.search(r'(?:password|pass|pwd)=([^&\s]+)', payload, re.IGNORECASE)

                    if user_match and pass_match:
                        username = user_match.group(1)
                        password = pass_match.group(1)

                        credentials.append({
                            'username': username,
                            'password': password,
                            'src_ip': pkt[TCP].src if hasattr(pkt, 'src') else 'Unknown',
                            'dst_ip': pkt[TCP].dst if hasattr(pkt, 'dst') else 'Unknown',
                            'timestamp': float(pkt.time)
                        })
            except Exception as e:
                continue

    return credentials

def extract_cookies(pcap_file):
    """Extract session cookies from HTTP traffic"""
    packets = rdpcap(pcap_file)
    cookies = []

    for pkt in packets:
        if TCP in pkt and Raw in pkt:
            try:
                payload = pkt[Raw].load.decode('utf-8', errors='ignore')

                # Look for Set-Cookie headers
                if "Set-Cookie:" in payload:
                    cookie_matches = re.findall(r'Set-Cookie:\s*([^\r\n]+)', payload)
                    for cookie in cookie_matches:
                        cookies.append({
                            'cookie': cookie,
                            'src_ip': pkt[TCP].src if hasattr(pkt, 'src') else 'Unknown'
                        })
            except:
                continue

    return cookies

def print_results(credentials, cookies):
    """Print extracted data"""
    print(f"\n{'='*70}")
    print("EXTRACTED CREDENTIALS")
    print(f"{'='*70}\n")

    if credentials:
        for i, cred in enumerate(credentials, 1):
            print(f"[{i}] Username: {cred['username']}")
            print(f"    Password: {cred['password']}")
            print(f"    Source: {cred['src_ip']} → {cred['dst_ip']}")
            print()
    else:
        print("No credentials found.\n")

    print(f"{'='*70}")
    print("EXTRACTED COOKIES")
    print(f"{'='*70}\n")

    if cookies:
        for i, cookie in enumerate(cookies, 1):
            print(f"[{i}] {cookie['cookie']}")
            print(f"    From: {cookie['src_ip']}\n")
    else:
        print("No cookies found.\n")

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 credential_extractor.py <pcap_file>")
        sys.exit(1)

    pcap_file = sys.argv[1]

    credentials = extract_credentials(pcap_file)
    cookies = extract_cookies(pcap_file)

    print_results(credentials, cookies)

    # Security findings
    print(f"{'='*70}")
    print("SECURITY FINDINGS")
    print(f"{'='*70}")
    if credentials:
        print("🚨 CRITICAL: Credentials transmitted in cleartext!")
        print("   Recommendation: Enforce HTTPS for all authentication")
    if cookies:
        print("⚠️  WARNING: Session cookies observed")
        print("   Check if Secure and HttpOnly flags are set")

if __name__ == "__main__":
    main()
```

### Script 2: HTTP Fuzzer

```python
#!/usr/bin/env python3
"""
Simple HTTP fuzzer using Scapy
"""

from scapy.all import IP, TCP, sr1, Raw, conf
import sys
import time

conf.verb = 0

def fuzz_http_headers(target, port=80):
    """Fuzz HTTP headers with various payloads"""

    fuzz_payloads = [
        # XSS attempts
        "<script>alert('XSS')</script>",
        "<img src=x onerror=alert('XSS')>",

        # SQLi attempts
        "' OR '1'='1",
        "1' UNION SELECT NULL--",

        # Command injection
        "; ls -la",
        "| cat /etc/passwd",

        # Buffer overflow attempts
        "A" * 1000,
        "A" * 10000,

        # Format string
        "%s%s%s%s%s",
        "%x%x%x%x%x",
    ]

    print(f"[*] Fuzzing HTTP server at {target}:{port}")
    print(f"[*] Testing {len(fuzz_payloads)} payloads...\n")

    vulnerabilities = []

    for i, payload in enumerate(fuzz_payloads, 1):
        # Craft HTTP request with fuzz payload
        http_request = f"GET /{payload} HTTP/1.1\r\n"
        http_request += f"Host: {target}\r\n"
        http_request += f"User-Agent: Fuzzer\r\n\r\n"

        packet = IP(dst=target)/TCP(dport=port, flags="PA")/Raw(load=http_request)

        # Send and capture response
        response = sr1(packet, timeout=2, verbose=False)

        if response and response.haslayer(Raw):
            response_data = response[Raw].load

            # Check for interesting responses
            if b"500" in response_data or b"error" in response_data.lower():
                print(f"[!] Payload {i}: Potential vulnerability")
                print(f"    Payload: {payload[:50]}...")
                vulnerabilities.append(payload)
            else:
                print(f"[.] Payload {i}: Normal response")
        else:
            print(f"[-] Payload {i}: No response")

        time.sleep(0.5)  # Rate limiting

    # Summary
    print(f"\n{'='*50}")
    print("FUZZING SUMMARY")
    print(f"{'='*50}")
    print(f"Total payloads tested: {len(fuzz_payloads)}")
    print(f"Potential vulnerabilities: {len(vulnerabilities)}")

    if vulnerabilities:
        print("\nPayloads that triggered errors:")
        for vuln in vulnerabilities:
            print(f"  - {vuln}")

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 http_fuzzer.py <target> [port]")
        print("Example: python3 http_fuzzer.py 192.168.20.100 80")
        sys.exit(1)

    target = sys.argv[1]
    port = int(sys.argv[2]) if len(sys.argv) > 2 else 80

    fuzz_http_headers(target, port)

if __name__ == "__main__":
    main()
```

---

## Use Case 3: Network Troubleshooting - Active Testing and Debugging

### Scenario Background
In the tcpdump workshop, you passively analyzed connection issues. Now with Scapy, you can **actively test** and **diagnose** network problems by:
- Sending custom packets to test connectivity
- Simulating network conditions
- Testing firewall rules
- Debugging routing issues
- Verifying service responses

The file server at 192.168.30.10 is still experiencing connection issues. Use Scapy to actively test and diagnose.

### Learning Objectives
- Use Scapy for active network diagnostics
- Test MTU and fragmentation issues
- Simulate connection problems
- Verify firewall rules
- Debug routing problems

---

## Solution A: Using Scapy REPL

### Step 1: Test Basic Connectivity

```python
>>> # ICMP ping test
>>> response = sr1(IP(dst="192.168.30.10")/ICMP(), timeout=2)
>>> if response:
...     print(f"✓ Host is UP (TTL: {response.ttl})")
... else:
...     print("✗ Host is DOWN or blocking ICMP")
...
✓ Host is UP (TTL: 64)
```

### Step 2: Test TCP Connectivity to Specific Port

```python
>>> # Test SMB port (445)
>>> syn = IP(dst="192.168.30.10")/TCP(dport=445, flags="S")
>>> response = sr1(syn, timeout=2)
>>>
>>> if response and response[TCP].flags == "SA":
...     print("✓ Port 445 is OPEN")
...     # Send RST to close
...     rst = IP(dst="192.168.30.10")/TCP(dport=445, flags="R")
...     send(rst, verbose=False)
... elif response and response[TCP].flags == "RA":
...     print("✗ Port 445 is CLOSED")
... else:
...     print("? Port 445 is FILTERED (no response)")
...
? Port 445 is FILTERED (no response)
```

### Step 3: Test MTU and Fragmentation

```python
>>> # Create large packet to test MTU
>>> large_packet = IP(dst="192.168.30.10")/ICMP()/"X"*2000
>>>
>>> # Try to send without fragmentation
>>> large_packet[IP].flags = "DF"  # Don't Fragment
>>> response = sr1(large_packet, timeout=2)
>>>
>>> if response and response.haslayer(ICMP) and response[ICMP].type == 3:
...     print(f"MTU issue detected! ICMP Type: {response[ICMP].type}, Code: {response[ICMP].code}")
```

### Step 4: Traceroute with Custom Packets

```python
>>> # Custom traceroute to file server
>>> for ttl in range(1, 15):
...     pkt = IP(dst="192.168.30.10", ttl=ttl)/ICMP()
...     response = sr1(pkt, timeout=1, verbose=False)
...     if response:
...         print(f"{ttl}: {response.src}")
...         if response.src == "192.168.30.10":
...             break
...     else:
...         print(f"{ttl}: * * *")
...
1: 192.168.30.1
2: 10.0.0.1
3: 192.168.30.10
```

### Step 5: Test Firewall Rules

```python
>>> # Test if firewall is blocking specific sources
>>> # Try from different source IPs (spoofing)
>>> for src in ["192.168.30.100", "10.0.0.50", "172.16.0.10"]:
...     pkt = IP(src=src, dst="192.168.30.10")/TCP(dport=445, flags="S")
...     response = sr1(pkt, timeout=1, verbose=False)
...     if response:
...         print(f"Source {src}: Response received")
...     else:
...         print(f"Source {src}: No response (blocked?)")
...
Source 192.168.30.100: Response received
Source 10.0.0.50: No response (blocked?)
Source 172.16.0.10: No response (blocked?)
```

### Step 6: Simulate Connection Reset Issue

```python
>>> # Capture baseline
>>> baseline = sniff(filter="host 192.168.30.10", count=10, timeout=5)
>>>
>>> # Count RST packets
>>> rst_count = sum(1 for pkt in baseline if TCP in pkt and pkt[TCP].flags & 0x04)
>>> print(f"RST packets in baseline: {rst_count}")
>>>
>>> # Inject RST to test reset handling
>>> conn = IP(dst="192.168.30.10")/TCP(dport=445, flags="S")
>>> syn_ack = sr1(conn, timeout=2)
>>>
>>> if syn_ack:
...     # Send premature RST
...     rst = IP(dst="192.168.30.10")/TCP(dport=445, sport=syn_ack[TCP].dport,
...                                        seq=syn_ack[TCP].ack, flags="R")
...     send(rst)
...     print("Sent RST - connection reset")
```

---

## Solution B: Using Scapy as Python Library

### Script 1: Advanced Network Diagnostic Tool

```python
#!/usr/bin/env python3
"""
Network Diagnostic Tool using Scapy
"""

from scapy.all import IP, ICMP, TCP, UDP, sr1, traceroute, conf
import sys

conf.verb = 0

class NetworkDiagnostic:
    def __init__(self, target):
        self.target = target
        self.results = {}

    def test_icmp(self):
        """Test ICMP connectivity"""
        print(f"[*] Testing ICMP connectivity to {self.target}...")

        response = sr1(IP(dst=self.target)/ICMP(), timeout=3, verbose=False)

        if response:
            self.results['icmp'] = {
                'status': 'UP',
                'ttl': response.ttl,
                'response_time': response.time
            }
            print(f"    ✓ Host is UP (TTL: {response.ttl})")
            return True
        else:
            self.results['icmp'] = {'status': 'DOWN'}
            print(f"    ✗ Host is DOWN or blocking ICMP")
            return False

    def test_tcp_port(self, port):
        """Test TCP port connectivity"""
        print(f"[*] Testing TCP port {port}...")

        syn = IP(dst=self.target)/TCP(dport=port, flags="S")
        response = sr1(syn, timeout=2, verbose=False)

        if response and response.haslayer(TCP):
            if response[TCP].flags == "SA":
                status = "OPEN"
                # Send RST to close
                rst = IP(dst=self.target)/TCP(dport=port, flags="R")
                sr1(rst, timeout=1, verbose=False)
            elif response[TCP].flags == "RA":
                status = "CLOSED"
            else:
                status = "UNKNOWN"
        else:
            status = "FILTERED"

        self.results[f'port_{port}'] = status
        print(f"    Port {port}: {status}")
        return status

    def test_mtu(self, size=1500):
        """Test MTU by sending large packets"""
        print(f"[*] Testing MTU with {size} byte packets...")

        # Create large packet with DF flag
        pkt = IP(dst=self.target, flags="DF")/ICMP()/"X"*(size-28)
        response = sr1(pkt, timeout=3, verbose=False)

        if response and response.haslayer(ICMP):
            if response[ICMP].type == 3 and response[ICMP].code == 4:
                print(f"    ✗ Packet too large (MTU exceeded)")
                self.results['mtu'] = 'EXCEEDED'
                return False

        print(f"    ✓ MTU supports {size} bytes")
        self.results['mtu'] = size
        return True

    def perform_traceroute(self, max_hops=30):
        """Perform traceroute"""
        print(f"[*] Performing traceroute to {self.target}...")

        route = []
        for ttl in range(1, max_hops + 1):
            pkt = IP(dst=self.target, ttl=ttl)/ICMP()
            response = sr1(pkt, timeout=2, verbose=False)

            if response:
                hop_ip = response.src
                route.append(hop_ip)
                print(f"    {ttl}: {hop_ip}")

                if response.src == self.target:
                    break
            else:
                route.append("* * *")
                print(f"    {ttl}: * * *")

        self.results['route'] = route
        return route

    def test_firewall_rules(self, port=445):
        """Test if firewall is filtering based on source"""
        print(f"[*] Testing firewall rules on port {port}...")

        test_sources = [
            "192.168.1.100",
            "10.0.0.50",
            "172.16.0.10"
        ]

        results = {}
        for src in test_sources:
            pkt = IP(src=src, dst=self.target)/TCP(dport=port, flags="S")
            response = sr1(pkt, timeout=2, verbose=False)

            if response:
                results[src] = "ALLOWED"
                print(f"    Source {src}: ALLOWED")
            else:
                results[src] = "BLOCKED"
                print(f"    Source {src}: BLOCKED")

        self.results['firewall_test'] = results
        return results

    def generate_report(self):
        """Generate diagnostic report"""
        print(f"\n{'='*60}")
        print(f"NETWORK DIAGNOSTIC REPORT: {self.target}")
        print(f"{'='*60}\n")

        for key, value in self.results.items():
            print(f"{key}: {value}")

        # Recommendations
        print(f"\n{'='*60}")
        print("RECOMMENDATIONS")
        print(f"{'='*60}")

        if self.results.get('icmp', {}).get('status') == 'DOWN':
            print("⚠️  Host not responding to ICMP - check firewall or host status")

        filtered_ports = [k for k, v in self.results.items() if 'port_' in k and v == 'FILTERED']
        if filtered_ports:
            print(f"⚠️  Filtered ports detected: {filtered_ports}")
            print("   Check firewall rules or IDS/IPS blocking")

        if self.results.get('mtu') == 'EXCEEDED':
            print("⚠️  MTU issues detected - check network path MTU")

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 network_diagnostic.py <target>")
        sys.exit(1)

    target = sys.argv[1]

    diag = NetworkDiagnostic(target)

    # Run tests
    diag.test_icmp()
    diag.test_tcp_port(445)  # SMB
    diag.test_tcp_port(22)   # SSH
    diag.test_tcp_port(80)   # HTTP
    diag.test_mtu(1500)
    diag.perform_traceroute(max_hops=10)
    diag.test_firewall_rules(445)

    # Generate report
    diag.generate_report()

if __name__ == "__main__":
    main()
```

### Script 2: Connection Reset Simulator

```python
#!/usr/bin/env python3
"""
Simulate connection reset issues for testing
"""

from scapy.all import IP, TCP, sniff, send, conf
import sys
import threading

conf.verb = 0

class ResetSimulator:
    def __init__(self, target_port=445):
        self.target_port = target_port
        self.running = False

    def packet_handler(self, pkt):
        """Inject RST packets for established connections"""
        if TCP in pkt:
            # Check if it's an established connection to our target port
            if pkt[TCP].dport == self.target_port and pkt[TCP].flags & 0x10:  # ACK flag
                # Create RST packet
                rst = IP(src=pkt[IP].dst, dst=pkt[IP].src)/\
                      TCP(sport=pkt[TCP].dport, dport=pkt[TCP].sport,
                          seq=pkt[TCP].ack, flags="R")

                send(rst, verbose=False)
                print(f"[!] Injected RST: {pkt[IP].src}:{pkt[TCP].sport} → {pkt[IP].dst}:{pkt[TCP].dport}")

    def start(self, filter_exp="tcp"):
        """Start simulating connection resets"""
        print(f"[*] Starting connection reset simulator...")
        print(f"[*] Target port: {self.target_port}")
        print(f"[*] Press Ctrl+C to stop\n")

        self.running = True

        try:
            sniff(filter=filter_exp, prn=self.packet_handler, store=False)
        except KeyboardInterrupt:
            print("\n[*] Stopping simulator...")
            self.running = False

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 reset_simulator.py <port>")
        print("Example: python3 reset_simulator.py 445")
        sys.exit(1)

    port = int(sys.argv[1])

    simulator = ResetSimulator(target_port=port)
    simulator.start(f"tcp port {port}")

if __name__ == "__main__":
    main()
```

---

## Summary and Next Steps

### What You've Learned

**Use Case 1: Incident Response**
- ✅ Detect port scans in PCAPs using Scapy
- ✅ Analyze scanning patterns programmatically
- ✅ Craft custom port scans for testing
- ✅ Build automated scan detection tools

**Use Case 2: Penetration Testing**
- ✅ Craft custom HTTP packets
- ✅ Extract credentials programmatically
- ✅ Fuzz applications with Scapy
- ✅ Automate security testing tasks

**Use Case 3: Network Troubleshooting**
- ✅ Perform active network diagnostics
- ✅ Test MTU and fragmentation
- ✅ Debug connectivity issues
- ✅ Test firewall rules actively

### Key Differences from tcpdump

| Task | tcpdump | Scapy |
|------|---------|-------|
| Port scan detection | Filter + count | Programmatic analysis + patterns |
| Credential extraction | grep + manual | Automated parsing |
| Connectivity testing | Passive only | Active testing |
| Traffic generation | ❌ Not possible | ✅ Full control |

### Practice Challenges

1. **Beginner**: Modify the port scanner to scan a range of 100 ports
2. **Intermediate**: Add OS fingerprinting to the scanner (analyze TCP options)
3. **Advanced**: Build a complete IDS that detects multiple attack types
4. **Expert**: Create a packet replay tool that modifies traffic on-the-fly

---

**Remember**: Always use Scapy responsibly and only on authorized networks! 🐍🔐
