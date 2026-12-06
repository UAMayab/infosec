#!/bin/bash
# Sample PCAP Generator for tcpdump Workshop
# Run this script to generate sample PCAP files for students
# Requires: tcpdump, nmap, curl, hping3 (optional)

set -e

PCAP_DIR="./sample_pcaps"
TARGET_IP="192.168.1.100"  # Change this to your target IP
ATTACKER_IP="192.168.1.50" # Change this to your attacker IP

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}tcpdump Workshop - PCAP Generator${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Error: Please run as root (sudo)${NC}"
    exit 1
fi

# Create directory for PCAPs
mkdir -p "$PCAP_DIR"
echo -e "${GREEN}[+] Created directory: $PCAP_DIR${NC}\n"

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check dependencies
echo -e "${YELLOW}[*] Checking dependencies...${NC}"
MISSING_DEPS=()

if ! command_exists tcpdump; then
    MISSING_DEPS+=("tcpdump")
fi

if ! command_exists nmap; then
    MISSING_DEPS+=("nmap")
fi

if ! command_exists curl; then
    MISSING_DEPS+=("curl")
fi

if [ ${#MISSING_DEPS[@]} -gt 0 ]; then
    echo -e "${RED}[!] Missing dependencies: ${MISSING_DEPS[*]}${NC}"
    echo -e "${YELLOW}[*] Install with: sudo apt-get install ${MISSING_DEPS[*]}${NC}"
    exit 1
fi

echo -e "${GREEN}[+] All dependencies satisfied${NC}\n"

# ============================================
# PCAP 1: Port Scan (Use Case 1)
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 1: Port Scan Attack${NC}"
echo -e "    This will simulate a TCP SYN scan"

read -p "Enter target IP for scan simulation [$TARGET_IP]: " input
TARGET_IP=${input:-$TARGET_IP}

# Start tcpdump in background
tcpdump -i any -w "$PCAP_DIR/01_port_scan.pcap" "host $TARGET_IP" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

# Wait for tcpdump to initialize
sleep 2

# Perform port scan
echo -e "${YELLOW}[*] Running Nmap SYN scan on common ports...${NC}"
nmap -sS "$TARGET_IP" -p 21,22,23,25,80,110,143,443,445,3306,3389,8080 -T4 --max-retries 1 >/dev/null 2>&1 || true

# Let capture run a bit more
sleep 2

# Stop tcpdump
kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/01_port_scan.pcap${NC}"
echo -e "${GREEN}    Contains: TCP SYN scan traffic${NC}\n"

# ============================================
# PCAP 2: HTTP Cleartext Credentials (Use Case 2)
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 2: HTTP Cleartext Credentials${NC}"
echo -e "    This will simulate HTTP POST with credentials"

# Start tcpdump in background
tcpdump -i any -w "$PCAP_DIR/02_http_credentials.pcap" "port 80" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

sleep 2

# Simulate HTTP login attempts
echo -e "${YELLOW}[*] Simulating HTTP login attempts...${NC}"

# These will likely fail (no real server), but traffic will be captured
curl -s -X POST http://httpbin.org/post \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "username=admin&password=Password123!" \
    -m 5 >/dev/null 2>&1 || true

curl -s -X POST http://httpbin.org/post \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "username=testuser&password=SecretPass456" \
    -m 5 >/dev/null 2>&1 || true

# SQL injection attempts
curl -s "http://httpbin.org/get?id=1'+OR+'1'='1" -m 5 >/dev/null 2>&1 || true
curl -s "http://httpbin.org/get?id=1+UNION+SELECT+null,null,null--" -m 5 >/dev/null 2>&1 || true

# XSS attempts
curl -s "http://httpbin.org/get?search=<script>alert('XSS')</script>" -m 5 >/dev/null 2>&1 || true

sleep 2

# Stop tcpdump
kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/02_http_credentials.pcap${NC}"
echo -e "${GREEN}    Contains: HTTP POST requests with credentials, SQLi, XSS${NC}\n"

# ============================================
# PCAP 3: Normal Web Browsing
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 3: Normal Web Browsing${NC}"

tcpdump -i any -w "$PCAP_DIR/03_web_browsing.pcap" "port 80 or port 443" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

sleep 2

echo -e "${YELLOW}[*] Generating web traffic...${NC}"
curl -s http://example.com >/dev/null 2>&1 || true
curl -s https://www.google.com >/dev/null 2>&1 || true
curl -s http://neverssl.com >/dev/null 2>&1 || true
curl -s http://httpbin.org/get >/dev/null 2>&1 || true

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/03_web_browsing.pcap${NC}"
echo -e "${GREEN}    Contains: Normal HTTP/HTTPS web traffic${NC}\n"

# ============================================
# PCAP 4: TCP 3-Way Handshake
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 4: TCP 3-Way Handshake${NC}"

tcpdump -i any -w "$PCAP_DIR/04_tcp_handshake.pcap" "port 80" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

sleep 2

echo -e "${YELLOW}[*] Creating TCP connections...${NC}"
curl -s http://example.com >/dev/null 2>&1 || true
curl -s http://neverssl.com >/dev/null 2>&1 || true

sleep 1

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/04_tcp_handshake.pcap${NC}"
echo -e "${GREEN}    Contains: Clean TCP 3-way handshakes${NC}\n"

# ============================================
# PCAP 5: ICMP Traffic (Ping)
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 5: ICMP Traffic${NC}"

tcpdump -i any -w "$PCAP_DIR/05_icmp_ping.pcap" "icmp" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

sleep 1

echo -e "${YELLOW}[*] Sending ICMP echo requests...${NC}"
ping -c 5 8.8.8.8 >/dev/null 2>&1 || true
ping -c 3 1.1.1.1 >/dev/null 2>&1 || true

sleep 1

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/05_icmp_ping.pcap${NC}"
echo -e "${GREEN}    Contains: ICMP echo request/reply (ping)${NC}\n"

# ============================================
# PCAP 6: DNS Queries
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 6: DNS Queries${NC}"

tcpdump -i any -w "$PCAP_DIR/06_dns_queries.pcap" "port 53" 2>/dev/null &
TCPDUMP_PID=$!
echo -e "${GREEN}[+] tcpdump started (PID: $TCPDUMP_PID)${NC}"

sleep 1

echo -e "${YELLOW}[*] Performing DNS lookups...${NC}"
nslookup google.com >/dev/null 2>&1 || true
nslookup github.com >/dev/null 2>&1 || true
nslookup facebook.com >/dev/null 2>&1 || true
nslookup malicious-domain-example.com >/dev/null 2>&1 || true

sleep 1

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/06_dns_queries.pcap${NC}"
echo -e "${GREEN}    Contains: DNS query and response packets${NC}\n"

# ============================================
# Display Summary
# ============================================
echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}Summary - Generated PCAP Files:${NC}"
echo -e "${GREEN}========================================${NC}\n"

ls -lh "$PCAP_DIR"/*.pcap 2>/dev/null | while read -r line; do
    echo -e "${GREEN}$line${NC}"
done

echo -e "\n${YELLOW}[*] Files saved in: $PCAP_DIR/${NC}"
echo -e "${GREEN}[+] All sample PCAPs generated successfully!${NC}\n"

# Create index file
cat > "$PCAP_DIR/README.md" << 'EOF'
# Sample PCAP Files for tcpdump Workshop

## File Descriptions

### 01_port_scan.pcap
**Use Case**: Incident Response - Port Scan Detection
**Contents**: TCP SYN scan targeting common ports (21, 22, 23, 25, 80, 110, 143, 443, 445, 3306, 3389, 8080)
**Practice**: Detect scanning patterns, identify open ports, extract attacker IP

**Useful Commands**:
```bash
# View all traffic
tcpdump -r 01_port_scan.pcap -nn

# Extract SYN packets only
tcpdump -r 01_port_scan.pcap -nn 'tcp[tcpflags] & tcp-syn != 0 and tcp[tcpflags] & tcp-ack == 0'

# Count scan attempts
tcpdump -r 01_port_scan.pcap -nn 'tcp[tcpflags] & tcp-syn != 0' | wc -l

# Find which ports were scanned
tcpdump -r 01_port_scan.pcap -nn 'tcp[tcpflags] & tcp-syn != 0' | awk '{print $5}' | cut -d'.' -f5 | sort -n | uniq
```

---

### 02_http_credentials.pcap
**Use Case**: Penetration Testing - Credential Capture
**Contents**: HTTP POST requests with cleartext credentials, SQL injection attempts, XSS payloads
**Practice**: Extract credentials, identify attack payloads, document security findings

**Useful Commands**:
```bash
# View HTTP traffic with payload
tcpdump -r 02_http_credentials.pcap -A -nn

# Extract POST requests
tcpdump -r 02_http_credentials.pcap -A 'tcp port 80' | grep -A 5 'POST'

# Find credentials
tcpdump -r 02_http_credentials.pcap -A | grep -E -i '(username|password)'

# Find SQL injection attempts
tcpdump -r 02_http_credentials.pcap -A | grep -E "(SELECT|UNION|OR 1=1)"

# Find XSS attempts
tcpdump -r 02_http_credentials.pcap -A | grep -i '<script'
```

---

### 03_web_browsing.pcap
**Use Case**: General Analysis
**Contents**: Normal web browsing traffic (HTTP/HTTPS)
**Practice**: Identify protocols, analyze connection patterns, practice basic filtering

**Useful Commands**:
```bash
# View all traffic
tcpdump -r 03_web_browsing.pcap -nn

# HTTP only
tcpdump -r 03_web_browsing.pcap -nn 'port 80'

# HTTPS only
tcpdump -r 03_web_browsing.pcap -nn 'port 443'

# Unique destination IPs
tcpdump -r 03_web_browsing.pcap -nn | awk '{print $5}' | cut -d'.' -f1-4 | sort -u
```

---

### 04_tcp_handshake.pcap
**Use Case**: Protocol Learning
**Contents**: Clean TCP 3-way handshakes
**Practice**: Identify SYN, SYN-ACK, ACK sequence, understand TCP flags

**Useful Commands**:
```bash
# View all with verbose output
tcpdump -r 04_tcp_handshake.pcap -nn -vv

# Show only SYN packets
tcpdump -r 04_tcp_handshake.pcap -nn 'tcp[tcpflags] & tcp-syn != 0'

# Show handshake sequence
tcpdump -r 04_tcp_handshake.pcap -nn 'tcp[tcpflags] & (tcp-syn|tcp-ack) != 0' | head -20
```

---

### 05_icmp_ping.pcap
**Use Case**: Network Troubleshooting
**Contents**: ICMP echo request and reply packets
**Practice**: Analyze ping responses, calculate RTT, detect network connectivity

**Useful Commands**:
```bash
# View all ICMP traffic
tcpdump -r 05_icmp_ping.pcap -nn

# Echo requests only
tcpdump -r 05_icmp_ping.pcap -nn 'icmp[icmptype] == icmp-echo'

# Echo replies only
tcpdump -r 05_icmp_ping.pcap -nn 'icmp[icmptype] == icmp-echoreply'

# Verbose for TTL and timing
tcpdump -r 05_icmp_ping.pcap -nn -vv
```

---

### 06_dns_queries.pcap
**Use Case**: Network Analysis
**Contents**: DNS queries and responses
**Practice**: Extract domain names, identify DNS servers, analyze query types

**Useful Commands**:
```bash
# View all DNS traffic
tcpdump -r 06_dns_queries.pcap -nn

# DNS queries only
tcpdump -r 06_dns_queries.pcap -nn 'udp port 53'

# Verbose DNS with full decode
tcpdump -r 06_dns_queries.pcap -nn -vv

# ASCII payload view
tcpdump -r 06_dns_queries.pcap -nn -A
```

---

## Workshop Exercise Suggestions

### Beginner Exercises
1. Open each PCAP and identify the primary protocol
2. Count the total number of packets in each file
3. Find the source and destination IPs in each capture
4. Identify TCP flags in the handshake PCAP

### Intermediate Exercises
1. Extract all unique destination ports from the port scan PCAP
2. Find and document all credentials in the HTTP PCAP
3. Calculate ping RTT from ICMP PCAP
4. List all domain names queried in DNS PCAP

### Advanced Exercises
1. Write a BPF filter that isolates only the port scan attack traffic
2. Create a penetration test report using evidence from HTTP PCAP
3. Build a timeline of events from the port scan PCAP
4. Correlate DNS queries with subsequent HTTP connections

---

## Tips for Analysis

1. **Always start with basic viewing**: `tcpdump -r file.pcap -nn`
2. **Use -A for ASCII payloads**: Useful for HTTP, DNS, clear text protocols
3. **Use -X for hex dump**: Detailed packet inspection
4. **Use -vv or -vvv**: More verbose protocol details
5. **Combine with grep/awk**: Extract specific information
6. **Import into Wireshark**: For visual analysis and advanced features

---

## Regenerating PCAPs

To regenerate these PCAPs with fresh traffic, run:
```bash
sudo ./generate_sample_pcaps.sh
```

Customize the script variables for your environment:
- `TARGET_IP` - IP to scan in port scan PCAP
- `ATTACKER_IP` - Source IP for attacks

---

**Created for**: tcpdump & BPF Rules Workshop
**License**: Educational Use
**Note**: These PCAPs are safe for educational analysis and contain no real sensitive data.
EOF

echo -e "${GREEN}[+] Created README.md in $PCAP_DIR/${NC}\n"

echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}Next Steps:${NC}"
echo -e "${YELLOW}========================================${NC}"
echo -e "1. Review PCAPs: cd $PCAP_DIR && ls -lh"
echo -e "2. Test a PCAP: tcpdump -r $PCAP_DIR/01_port_scan.pcap -nn"
echo -e "3. Distribute to students for workshop exercises"
echo -e "4. Open in Wireshark for visual analysis"
echo -e "\n${GREEN}Happy packet hunting! 🔍📡${NC}\n"
