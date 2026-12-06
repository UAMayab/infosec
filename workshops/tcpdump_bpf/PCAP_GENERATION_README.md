# PCAP Generation Guide for tcpdump Workshop

This directory contains scripts to generate sample PCAP files for your tcpdump workshop. These PCAPs provide realistic traffic patterns for students to analyze.

---

## Quick Start

### Option 1: Interactive Menu (Recommended)
```bash
sudo ./setup_workshop_pcaps.sh
```
This launches an interactive menu where you can choose what to generate.

### Option 2: Generate Everything
```bash
sudo ./generate_sample_pcaps.sh
sudo ./generate_advanced_pcaps.sh
sudo ./create_text2pcap_samples.sh
```

### Option 3: No Network Required
If you don't have network access or want consistent results:
```bash
sudo ./create_text2pcap_samples.sh
```

---

## Available Scripts

### 1. `setup_workshop_pcaps.sh` - Master Control Script
**Interactive menu system** to generate PCAPs based on your needs.

**Features:**
- Quick Setup (basic PCAPs for beginners)
- Advanced Setup (complex scenarios)
- Clean Examples (no network required)
- Full Setup (everything)
- Custom selection
- Test existing PCAPs
- Cleanup option

**Usage:**
```bash
sudo ./setup_workshop_pcaps.sh
```

---

### 2. `generate_sample_pcaps.sh` - Basic Traffic Generator
Generates **6 essential PCAPs** using real network traffic.

**Generated Files:**
- `01_port_scan.pcap` - Nmap TCP SYN scan
- `02_http_credentials.pcap` - HTTP POST with cleartext credentials
- `03_web_browsing.pcap` - Normal HTTP/HTTPS traffic
- `04_tcp_handshake.pcap` - Clean TCP 3-way handshakes
- `05_icmp_ping.pcap` - ICMP echo request/reply
- `06_dns_queries.pcap` - DNS query and response packets

**Requirements:**
- Active network connection
- `tcpdump`, `nmap`, `curl`, `nslookup`

**Usage:**
```bash
sudo ./generate_sample_pcaps.sh
```

**Customization:**
Edit these variables in the script:
```bash
TARGET_IP="192.168.1.100"    # Target for port scan
ATTACKER_IP="192.168.1.50"   # Source IP
```

---

### 3. `generate_advanced_pcaps.sh` - Advanced Scenarios
Generates **7 advanced PCAPs** for complex analysis.

**Generated Files:**
- `07_tcp_resets.pcap` - TCP RST packets (connection resets)
- `08_arp_traffic.pcap` - ARP request/reply
- `09_smb_traffic.pcap` - SMB/CIFS file sharing
- `10_ssh_traffic.pcap` - SSH connection attempts
- `11_large_transfer.pcap` - Large HTTP download (TCP window management)
- `12_mixed_protocols.pcap` - DNS, HTTP, HTTPS, ICMP, SSH
- `13_ftp_traffic.pcap` - FTP control channel (if FTP available)
- `14_syn_flood.pcap` - SYN flood attack (requires `hping3` and confirmation)

**Requirements:**
- Active network connection
- `tcpdump`, `hping3` (optional), `python3`, `netcat`
- Isolated lab network (for SYN flood)

**Usage:**
```bash
sudo ./generate_advanced_pcaps.sh
```

**⚠️ Warning:**
SYN flood generation requires explicit confirmation and should ONLY be run in isolated lab environments.

---

### 4. `create_text2pcap_samples.sh` - Pre-defined Traffic
Generates **7 perfect PCAPs** from hex dumps (no network required).

**Generated Files:**
- `handshake_clean.pcap` - Perfect TCP 3-way handshake
- `http_get_clean.pcap` - HTTP GET request and 200 OK response
- `icmp_clean.pcap` - ICMP echo request/reply
- `arp_clean.pcap` - ARP request/reply
- `dns_clean.pcap` - DNS query and response
- `tcp_rst_clean.pcap` - TCP RST packet
- `http_credentials_clean.pcap` - HTTP POST with credentials

**Advantages:**
- No network required
- Consistent, predictable content
- Perfect for teaching specific concepts
- Clean, minimal traffic

**Requirements:**
- `text2pcap` (part of Wireshark/tshark package)

**Usage:**
```bash
sudo ./create_text2pcap_samples.sh
```

---

## Generated PCAP Directory Structure

After running the scripts, you'll have:
```
sample_pcaps/
├── 01_port_scan.pcap
├── 02_http_credentials.pcap
├── 03_web_browsing.pcap
├── 04_tcp_handshake.pcap
├── 05_icmp_ping.pcap
├── 06_dns_queries.pcap
├── 07_tcp_resets.pcap
├── 08_arp_traffic.pcap
├── 09_smb_traffic.pcap
├── 10_ssh_traffic.pcap
├── 11_large_transfer.pcap
├── 12_mixed_protocols.pcap
├── handshake_clean.pcap
├── http_get_clean.pcap
├── icmp_clean.pcap
├── arp_clean.pcap
├── dns_clean.pcap
├── tcp_rst_clean.pcap
├── http_credentials_clean.pcap
└── README.md
```

---

## Mapping PCAPs to Workshop Use Cases

### Use Case 1: Incident Response - Port Scan Detection
**Primary PCAP:** `01_port_scan.pcap`
**Learning Goals:**
- Detect TCP SYN scans
- Identify attacker IP
- Extract targeted ports
- Distinguish open vs closed ports

**Analysis Commands:**
```bash
# View scan traffic
tcpdump -r sample_pcaps/01_port_scan.pcap -nn

# Extract SYN packets only
tcpdump -r sample_pcaps/01_port_scan.pcap -nn 'tcp[tcpflags] & tcp-syn != 0 and tcp[tcpflags] & tcp-ack == 0'

# Find scanned ports
tcpdump -r sample_pcaps/01_port_scan.pcap -nn 'tcp[tcpflags] & tcp-syn != 0' | awk '{print $5}' | cut -d'.' -f5 | sort -n | uniq
```

---

### Use Case 2: Penetration Testing - Credential Capture
**Primary PCAPs:**
- `02_http_credentials.pcap` (live traffic)
- `http_credentials_clean.pcap` (clean example)

**Learning Goals:**
- Extract cleartext credentials
- Identify SQL injection payloads
- Find XSS attempts
- Document security findings

**Analysis Commands:**
```bash
# View HTTP payload
tcpdump -r sample_pcaps/02_http_credentials.pcap -A -nn

# Extract POST requests
tcpdump -r sample_pcaps/02_http_credentials.pcap -A | grep -A 5 'POST'

# Find credentials
tcpdump -r sample_pcaps/02_http_credentials.pcap -A | grep -i 'password'

# Find SQLi attempts
tcpdump -r sample_pcaps/02_http_credentials.pcap -A | grep -E "(UNION|SELECT|OR 1=1)"
```

---

### Use Case 3: Network Troubleshooting - Connection Issues
**Primary PCAPs:**
- `07_tcp_resets.pcap` (RST packets)
- `11_large_transfer.pcap` (window management)

**Learning Goals:**
- Identify connection resets
- Detect retransmissions
- Analyze TCP window sizes
- Troubleshoot network issues

**Analysis Commands:**
```bash
# Find RST packets
tcpdump -r sample_pcaps/07_tcp_resets.pcap -nn 'tcp[tcpflags] & tcp-rst != 0'

# View verbose for window analysis
tcpdump -r sample_pcaps/11_large_transfer.pcap -nn -vv | grep "win"
```

---

## Distribution Options for Students

### Option A: Distribute All PCAPs
Zip the entire `sample_pcaps/` directory:
```bash
zip -r workshop_pcaps.zip sample_pcaps/
```

### Option B: Distribute by Use Case
Create separate archives for each use case:
```bash
# Use Case 1
zip usecase1_pcaps.zip sample_pcaps/01_port_scan.pcap sample_pcaps/handshake_clean.pcap

# Use Case 2
zip usecase2_pcaps.zip sample_pcaps/02_http_credentials.pcap sample_pcaps/http_*_clean.pcap sample_pcaps/03_web_browsing.pcap

# Use Case 3
zip usecase3_pcaps.zip sample_pcaps/07_tcp_resets.pcap sample_pcaps/11_large_transfer.pcap sample_pcaps/09_smb_traffic.pcap
```

### Option C: Cloud Distribution
Upload to your course LMS or cloud storage:
```bash
# Example: Copy to course materials directory
cp -r sample_pcaps/ /path/to/course/materials/
```

---

## Testing Generated PCAPs

### Quick Validation
```bash
# Test all PCAPs exist and contain packets
for pcap in sample_pcaps/*.pcap; do
    echo "Testing: $pcap"
    tcpdump -r "$pcap" -nn -c 1 >/dev/null 2>&1 && echo "✓ Valid" || echo "✗ Invalid"
done
```

### Detailed Testing
```bash
# Count packets in each file
for pcap in sample_pcaps/*.pcap; do
    count=$(tcpdump -r "$pcap" 2>/dev/null | wc -l)
    echo "$pcap: $count packets"
done
```

### View in Wireshark
```bash
wireshark sample_pcaps/01_port_scan.pcap &
```

---

## Troubleshooting

### Issue: Permission Denied
**Solution:**
```bash
sudo ./script_name.sh
# Or grant tcpdump capabilities:
sudo setcap cap_net_raw,cap_net_admin=eip /usr/bin/tcpdump
```

### Issue: No packets captured
**Possible causes:**
- Wrong interface (use `tcpdump -D` to list)
- Firewall blocking traffic
- No active network connection

**Solution:**
```bash
# Check interfaces
tcpdump -D

# Test capture on specific interface
sudo tcpdump -i eth0 -c 5
```

### Issue: Missing dependencies
**Solution:**
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install tcpdump nmap curl hping3 wireshark-common python3

# Red Hat/CentOS
sudo yum install tcpdump nmap curl hping3 wireshark python3
```

### Issue: text2pcap not found
**Solution:**
```bash
# Install Wireshark components
sudo apt-get install wireshark-common tshark
```

---

## Customization Tips

### Changing Target IPs
Edit the script variables before running:
```bash
# In generate_sample_pcaps.sh
TARGET_IP="10.0.0.50"        # Your target VM IP
ATTACKER_IP="10.0.0.100"     # Your attacker VM IP
```

### Adding Custom Scenarios
Add your own traffic generation to the scripts:
```bash
# Example: Capture telnet traffic
tcpdump -i eth0 -w sample_pcaps/15_telnet.pcap "port 23" &
TCPDUMP_PID=$!
sleep 2

# Generate telnet traffic
timeout 3 telnet example.com 2>/dev/null || true

sleep 2
kill $TCPDUMP_PID
```

### Filtering PCAPs Post-Generation
Create filtered versions for specific exercises:
```bash
# Extract only HTTP GET requests
tcpdump -r sample_pcaps/03_web_browsing.pcap -w filtered_gets.pcap 'tcp port 80 and tcp[((tcp[12:1] & 0xf0) >> 2):4] = 0x47455420'
```

---

## Best Practices

### For Instructors:
1. **Generate PCAPs before class** - Don't generate during workshop
2. **Test all PCAPs** - Verify they contain expected traffic
3. **Provide README** - Include the sample_pcaps/README.md with distribution
4. **Sanitize if needed** - Remove any real sensitive data
5. **Backup originals** - Keep master copies separate from student distribution

### For Students:
1. **Download PCAPs locally** - Don't analyze over network shares
2. **Use dedicated directory** - Keep workshop files organized
3. **Practice with clean examples first** - Before complex captures
4. **Compare with live traffic** - Generate your own for comparison
5. **Document findings** - Take notes on interesting patterns

---

## Legal and Ethical Notes

⚠️ **IMPORTANT:**
- Port scanning: Only scan systems you own or have written permission to test
- SYN flood: Only in isolated lab environments, never production networks
- Credential capture: Use fake credentials only, never capture real user data
- Distribution: Ensure PCAPs don't contain real sensitive information

**Always:**
- Obtain written authorization before capturing network traffic
- Only use these techniques in authorized educational settings
- Follow your institution's acceptable use policies
- Respect privacy laws (GDPR, FERPA, etc.)

---

## Additional Resources

### Sample PCAP Repositories
- **Malware Traffic Analysis**: https://malware-traffic-analysis.net
- **Wireshark Sample Captures**: https://wiki.wireshark.org/SampleCaptures
- **PacketLife**: https://packetlife.net/captures

### Tools for PCAP Analysis
- **Wireshark**: GUI packet analyzer
- **tshark**: Command-line Wireshark
- **tcpflow**: TCP stream reassembly
- **NetworkMiner**: Network forensic analysis
- **Bro/Zeek**: Network security monitoring

---

## Support and Contribution

### Getting Help
- Check script comments for detailed explanations
- Review workshop documentation (tcpdump_workshop_guide.md)
- Consult use case examples (tcpdump_use_cases.md)
- Refer to instructor guide (tcpdump_workshop_instructor_guide.md)

### Contributing
Have ideas for new scenarios? Edit the scripts and add your own:
1. Follow existing script structure
2. Add clear comments
3. Update this README with new PCAPs
4. Test thoroughly before distribution

---

## Changelog

**v1.0** - Initial release
- Basic PCAP generation (6 files)
- Advanced scenarios (7 files)
- Clean examples (7 files)
- Interactive menu system
- Comprehensive documentation

---

## License

These scripts and generated PCAPs are for **educational use only**.

---

**Happy PCAP Hunting! 🔍📡**

*Questions? See the instructor guide or open an issue.*
