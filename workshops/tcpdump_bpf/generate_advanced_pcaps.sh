#!/bin/bash
# Advanced PCAP Generator for tcpdump Workshop
# Generates more complex scenarios including network issues
# Requires: tcpdump, hping3, netcat, python3

set -e

PCAP_DIR="./sample_pcaps"
TARGET_IP="192.168.1.100"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Advanced PCAP Generator${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Error: Please run as root (sudo)${NC}"
    exit 1
fi

mkdir -p "$PCAP_DIR"

# ============================================
# PCAP 7: TCP Connection Resets (Use Case 3)
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 7: TCP Connection Resets${NC}"
echo -e "    Simulating connection reset scenarios"

# Create a simple Python server that resets connections
cat > /tmp/reset_server.py << 'PYEOF'
#!/usr/bin/env python3
import socket
import sys
import time

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind(('0.0.0.0', 8888))
server.listen(5)
print("Reset server listening on port 8888")

try:
    for i in range(3):
        client, addr = server.accept()
        print(f"Connection {i+1} from {addr}")
        time.sleep(0.1)
        # Force RST by setting SO_LINGER
        client.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER, bytes([1, 0, 0, 0, 0, 0, 0, 0]))
        client.close()
        time.sleep(0.5)
except KeyboardInterrupt:
    pass
finally:
    server.close()
PYEOF

chmod +x /tmp/reset_server.py

# Start tcpdump
tcpdump -i any -w "$PCAP_DIR/07_tcp_resets.pcap" "port 8888" 2>/dev/null &
TCPDUMP_PID=$!
sleep 2

# Start reset server in background
python3 /tmp/reset_server.py &
SERVER_PID=$!
sleep 2

# Connect to server multiple times (will get RST)
echo -e "${YELLOW}[*] Creating connections that will be reset...${NC}"
for i in {1..3}; do
    timeout 2 nc localhost 8888 2>/dev/null || true
    sleep 1
done

sleep 2

# Cleanup
kill $SERVER_PID 2>/dev/null || true
kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true
rm /tmp/reset_server.py

echo -e "${GREEN}[+] Created: $PCAP_DIR/07_tcp_resets.pcap${NC}"
echo -e "${GREEN}    Contains: TCP RST packets (connection resets)${NC}\n"

# ============================================
# PCAP 8: ARP Traffic
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 8: ARP Traffic${NC}"

tcpdump -i any -w "$PCAP_DIR/08_arp_traffic.pcap" "arp" 2>/dev/null &
TCPDUMP_PID=$!
sleep 1

echo -e "${YELLOW}[*] Generating ARP requests...${NC}"
# Ping a few IPs to generate ARP traffic
ping -c 2 -W 1 192.168.1.1 >/dev/null 2>&1 || true
ping -c 2 -W 1 8.8.8.8 >/dev/null 2>&1 || true

# Force ARP cache clear and reping
ip neigh flush all 2>/dev/null || true
ping -c 2 -W 1 192.168.1.1 >/dev/null 2>&1 || true

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/08_arp_traffic.pcap${NC}"
echo -e "${GREEN}    Contains: ARP request/reply packets${NC}\n"

# ============================================
# PCAP 9: SMB/CIFS Traffic Simulation
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 9: SMB/File Share Traffic${NC}"

tcpdump -i any -w "$PCAP_DIR/09_smb_traffic.pcap" "port 445 or port 139" 2>/dev/null &
TCPDUMP_PID=$!
sleep 2

echo -e "${YELLOW}[*] Attempting SMB connections...${NC}"
# Try to connect to common SMB ports (will likely fail but generate traffic)
timeout 2 nc -v localhost 445 2>/dev/null || true
timeout 2 nc -v localhost 139 2>/dev/null || true

# If smbclient is available
if command -v smbclient >/dev/null 2>&1; then
    timeout 3 smbclient -L localhost -N 2>/dev/null || true
fi

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/09_smb_traffic.pcap${NC}"
echo -e "${GREEN}    Contains: SMB/CIFS connection attempts${NC}\n"

# ============================================
# PCAP 10: SSH Connections
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 10: SSH Traffic${NC}"

tcpdump -i any -w "$PCAP_DIR/10_ssh_traffic.pcap" "port 22" 2>/dev/null &
TCPDUMP_PID=$!
sleep 2

echo -e "${YELLOW}[*] Generating SSH connection attempts...${NC}"
# Try SSH connection (will show handshake even if fails)
timeout 3 ssh -o ConnectTimeout=2 -o StrictHostKeyChecking=no localhost 'exit' 2>/dev/null || true
timeout 3 ssh -o ConnectTimeout=2 -o StrictHostKeyChecking=no 8.8.8.8 'exit' 2>/dev/null || true

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/10_ssh_traffic.pcap${NC}"
echo -e "${GREEN}    Contains: SSH connection attempts${NC}\n"

# ============================================
# PCAP 11: Large HTTP Transfer
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 11: Large HTTP Transfer${NC}"

tcpdump -i any -w "$PCAP_DIR/11_large_transfer.pcap" "port 80" 2>/dev/null &
TCPDUMP_PID=$!
sleep 2

echo -e "${YELLOW}[*] Downloading large file...${NC}"
# Download a larger file to see TCP window management
curl -s http://ipv4.download.thinkbroadband.com/5MB.zip -o /dev/null 2>&1 || \
curl -s http://speedtest.ftp.otenet.gr/files/test1Mb.db -o /dev/null 2>&1 || \
curl -s http://www.google.com -o /dev/null 2>&1 || true

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/11_large_transfer.pcap${NC}"
echo -e "${GREEN}    Contains: Large HTTP download with TCP window management${NC}\n"

# ============================================
# PCAP 12: Mixed Protocol Traffic
# ============================================
echo -e "${YELLOW}[*] Generating PCAP 12: Mixed Protocol Traffic${NC}"

tcpdump -i any -w "$PCAP_DIR/12_mixed_protocols.pcap" 2>/dev/null &
TCPDUMP_PID=$!
sleep 2

echo -e "${YELLOW}[*] Generating diverse traffic...${NC}"
# DNS
nslookup google.com >/dev/null 2>&1 || true

# HTTP
curl -s http://example.com >/dev/null 2>&1 || true

# HTTPS
curl -s https://www.google.com >/dev/null 2>&1 || true

# ICMP
ping -c 3 8.8.8.8 >/dev/null 2>&1 || true

# SSH attempt
timeout 2 ssh -o ConnectTimeout=1 localhost 'exit' 2>/dev/null || true

sleep 2

kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true

echo -e "${GREEN}[+] Created: $PCAP_DIR/12_mixed_protocols.pcap${NC}"
echo -e "${GREEN}    Contains: Mixed DNS, HTTP, HTTPS, ICMP, SSH${NC}\n"

# ============================================
# PCAP 13: FTP Traffic (if available)
# ============================================
if command -v ftp >/dev/null 2>&1; then
    echo -e "${YELLOW}[*] Generating PCAP 13: FTP Traffic${NC}"

    tcpdump -i any -w "$PCAP_DIR/13_ftp_traffic.pcap" "port 21 or port 20" 2>/dev/null &
    TCPDUMP_PID=$!
    sleep 2

    echo -e "${YELLOW}[*] Attempting FTP connection...${NC}"
    timeout 3 ftp -n ftp.debian.org <<EOF 2>/dev/null || true
user anonymous anonymous@
bye
EOF

    sleep 2

    kill $TCPDUMP_PID 2>/dev/null || true
    wait $TCPDUMP_PID 2>/dev/null || true

    echo -e "${GREEN}[+] Created: $PCAP_DIR/13_ftp_traffic.pcap${NC}"
    echo -e "${GREEN}    Contains: FTP control channel traffic${NC}\n"
fi

# ============================================
# PCAP 14: SYN Flood Attack Simulation
# ============================================
if command -v hping3 >/dev/null 2>&1; then
    echo -e "${YELLOW}[*] Generating PCAP 14: SYN Flood Simulation${NC}"
    echo -e "${RED}    WARNING: Only run this in isolated lab environment!${NC}"

    read -p "Are you in an isolated lab environment? (yes/no): " confirm
    if [ "$confirm" = "yes" ]; then
        read -p "Enter target IP for SYN flood simulation: " flood_target

        tcpdump -i any -w "$PCAP_DIR/14_syn_flood.pcap" "host $flood_target" 2>/dev/null &
        TCPDUMP_PID=$!
        sleep 2

        echo -e "${YELLOW}[*] Sending SYN flood (50 packets)...${NC}"
        hping3 -S -p 80 --flood --count 50 "$flood_target" >/dev/null 2>&1 || true

        sleep 2

        kill $TCPDUMP_PID 2>/dev/null || true
        wait $TCPDUMP_PID 2>/dev/null || true

        echo -e "${GREEN}[+] Created: $PCAP_DIR/14_syn_flood.pcap${NC}"
        echo -e "${GREEN}    Contains: SYN flood attack pattern${NC}\n"
    else
        echo -e "${YELLOW}[!] Skipping SYN flood PCAP generation${NC}\n"
    fi
else
    echo -e "${YELLOW}[!] hping3 not found, skipping SYN flood PCAP${NC}"
    echo -e "    Install with: sudo apt-get install hping3\n"
fi

# ============================================
# Display Summary
# ============================================
echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}Advanced PCAPs Generated:${NC}"
echo -e "${GREEN}========================================${NC}\n"

ls -lh "$PCAP_DIR"/*.pcap 2>/dev/null | tail -n 8 | while read -r line; do
    echo -e "${GREEN}$line${NC}"
done

echo -e "\n${GREEN}[+] Advanced PCAP generation complete!${NC}"
echo -e "${YELLOW}[*] Total PCAPs in directory:${NC}"
ls -1 "$PCAP_DIR"/*.pcap 2>/dev/null | wc -l

echo -e "\n${YELLOW}Tip: Use these PCAPs for advanced workshop exercises${NC}"
echo -e "${YELLOW}     View with: tcpdump -r $PCAP_DIR/<filename>.pcap -nn${NC}\n"
