#!/bin/bash
# Create PCAPs from text using text2pcap
# These are pre-defined packets for consistent workshop experience
# No actual network traffic needed!

set -e

PCAP_DIR="./sample_pcaps"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Text-to-PCAP Generator${NC}"
echo -e "${GREEN}(No live traffic needed!)${NC}"
echo -e "${GREEN}========================================${NC}\n"

# Check if text2pcap is available
if ! command -v text2pcap >/dev/null 2>&1; then
    echo -e "${YELLOW}[!] text2pcap not found. Installing...${NC}"
    sudo apt-get update && sudo apt-get install -y wireshark-common || {
        echo "Failed to install text2pcap. Please install Wireshark/tshark package."
        exit 1
    }
fi

mkdir -p "$PCAP_DIR"

# ============================================
# Simple TCP 3-Way Handshake
# ============================================
echo -e "${YELLOW}[*] Creating TCP 3-way handshake PCAP...${NC}"

cat > /tmp/tcp_handshake.txt << 'EOF'
# TCP 3-Way Handshake Example
# Client (192.168.1.100:54321) -> Server (192.168.1.200:80)

# Packet 1: SYN
0000   45 00 00 3c 1c 46 40 00 40 06 b1 e6 c0 a8 01 64
0010   c0 a8 01 c8 d4 31 00 50 00 00 00 00 00 00 00 00
0020   a0 02 72 10 fe 30 00 00 02 04 05 b4 04 02 08 0a
0030   00 62 ef 8f 00 00 00 00 01 03 03 07

# Packet 2: SYN-ACK
0000   45 00 00 3c 00 00 40 00 40 06 cd 2c c0 a8 01 c8
0010   c0 a8 01 64 00 50 d4 31 00 00 00 01 00 00 00 01
0020   a0 12 71 20 fe 30 00 00 02 04 05 b4 04 02 08 0a
0030   00 62 ef 90 00 62 ef 8f 01 03 03 07

# Packet 3: ACK
0000   45 00 00 34 1c 47 40 00 40 06 b1 ed c0 a8 01 64
0010   c0 a8 01 c8 d4 31 00 50 00 00 00 01 00 00 00 02
0020   80 10 00 e5 fe 28 00 00 01 01 08 0a 00 62 ef 91
0030   00 62 ef 90
EOF

text2pcap -t "%Y-%m-%d %H:%M:%S." /tmp/tcp_handshake.txt "$PCAP_DIR/handshake_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: handshake_clean.pcap${NC}"

# ============================================
# HTTP GET Request with Response
# ============================================
echo -e "${YELLOW}[*] Creating HTTP GET request PCAP...${NC}"

cat > /tmp/http_get.txt << 'EOF'
# HTTP GET Request
0000   45 00 00 c8 1c 48 40 00 40 06 b1 5a c0 a8 01 64
0010   5d b8 d8 22 d4 32 00 50 00 00 00 01 00 00 00 01
0020   80 18 00 e5 fe bc 00 00 01 01 08 0a 00 62 ef 92
0030   00 62 ef 91 47 45 54 20 2f 69 6e 64 65 78 2e 68
0040   74 6d 6c 20 48 54 54 50 2f 31 2e 31 0d 0a 48 6f
0050   73 74 3a 20 77 77 77 2e 65 78 61 6d 70 6c 65 2e
0060   63 6f 6d 0d 0a 55 73 65 72 2d 41 67 65 6e 74 3a
0070   20 63 75 72 6c 2f 37 2e 36 38 2e 30 0d 0a 41 63
0080   63 65 70 74 3a 20 2a 2f 2a 0d 0a 0d 0a

# HTTP 200 OK Response
0000   45 00 01 2c 00 01 40 00 40 06 cc c7 5d b8 d8 22
0010   c0 a8 01 64 00 50 d4 32 00 00 00 01 00 00 00 95
0020   80 18 00 e5 ff 20 00 00 01 01 08 0a 00 62 ef 93
0030   00 62 ef 92 48 54 54 50 2f 31 2e 31 20 32 30 30
0040   20 4f 4b 0d 0a 43 6f 6e 74 65 6e 74 2d 54 79 70
0050   65 3a 20 74 65 78 74 2f 68 74 6d 6c 0d 0a 43 6f
0060   6e 74 65 6e 74 2d 4c 65 6e 67 74 68 3a 20 31 32
0070   37 0d 0a 0d 0a 3c 68 74 6d 6c 3e 3c 68 65 61 64
0080   3e 3c 74 69 74 6c 65 3e 45 78 61 6d 70 6c 65 3c
0090   2f 74 69 74 6c 65 3e 3c 2f 68 65 61 64 3e 3c 62
00a0   6f 64 79 3e 3c 68 31 3e 48 65 6c 6c 6f 20 57 6f
00b0   72 6c 64 21 3c 2f 68 31 3e 3c 2f 62 6f 64 79 3e
00c0   3c 2f 68 74 6d 6c 3e
EOF

text2pcap /tmp/http_get.txt "$PCAP_DIR/http_get_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: http_get_clean.pcap${NC}"

# ============================================
# ICMP Echo Request/Reply (Ping)
# ============================================
echo -e "${YELLOW}[*] Creating ICMP ping PCAP...${NC}"

cat > /tmp/icmp_ping.txt << 'EOF'
# ICMP Echo Request
0000   45 00 00 54 00 00 40 00 40 01 b6 5e c0 a8 01 64
0010   08 08 08 08 08 00 f7 ff 02 00 01 00 61 62 63 64
0020   65 66 67 68 69 6a 6b 6c 6d 6e 6f 70 71 72 73 74
0030   75 76 77 61 62 63 64 65 66 67 68 69

# ICMP Echo Reply
0000   45 00 00 54 1c 49 00 00 40 01 9a 15 08 08 08 08
0010   c0 a8 01 64 00 00 ff ff 02 00 01 00 61 62 63 64
0020   65 66 67 68 69 6a 6b 6c 6d 6e 6f 70 71 72 73 74
0030   75 76 77 61 62 63 64 65 66 67 68 69
EOF

text2pcap /tmp/icmp_ping.txt "$PCAP_DIR/icmp_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: icmp_clean.pcap${NC}"

# ============================================
# ARP Request/Reply
# ============================================
echo -e "${YELLOW}[*] Creating ARP PCAP...${NC}"

cat > /tmp/arp.txt << 'EOF'
# ARP Request: Who has 192.168.1.1?
0000   ff ff ff ff ff ff 00 0c 29 3a 2e 8c 08 06 00 01
0010   08 00 06 04 00 01 00 0c 29 3a 2e 8c c0 a8 01 64
0020   00 00 00 00 00 00 c0 a8 01 01

# ARP Reply: 192.168.1.1 is at MAC 00:11:22:33:44:55
0000   00 0c 29 3a 2e 8c 00 11 22 33 44 55 08 06 00 01
0010   08 00 06 04 00 02 00 11 22 33 44 55 c0 a8 01 01
0020   00 0c 29 3a 2e 8c c0 a8 01 64
EOF

text2pcap -l 1 /tmp/arp.txt "$PCAP_DIR/arp_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: arp_clean.pcap${NC}"

# ============================================
# DNS Query/Response
# ============================================
echo -e "${YELLOW}[*] Creating DNS query PCAP...${NC}"

cat > /tmp/dns.txt << 'EOF'
# DNS Query for google.com
0000   45 00 00 3c 1c 4a 40 00 40 11 b1 b8 c0 a8 01 64
0010   08 08 08 08 c3 50 00 35 00 28 8f 23 aa aa 01 00
0020   00 01 00 00 00 00 00 00 06 67 6f 6f 67 6c 65 03
0030   63 6f 6d 00 00 01 00 01

# DNS Response with IP
0000   45 00 00 60 1c 4b 40 00 40 11 b1 93 08 08 08 08
0010   c0 a8 01 64 00 35 c3 50 00 4c 8f 47 aa aa 81 80
0020   00 01 00 01 00 00 00 00 06 67 6f 6f 67 6c 65 03
0030   63 6f 6d 00 00 01 00 01 c0 0c 00 01 00 01 00 00
0040   00 1e 00 04 8e fa b7 8e
EOF

text2pcap /tmp/dns.txt "$PCAP_DIR/dns_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: dns_clean.pcap${NC}"

# ============================================
# TCP RST Packet
# ============================================
echo -e "${YELLOW}[*] Creating TCP RST PCAP...${NC}"

cat > /tmp/tcp_rst.txt << 'EOF'
# Established connection packet
0000   45 00 00 34 1c 4c 40 00 40 06 b1 e8 c0 a8 01 64
0010   c0 a8 01 c8 d4 33 00 50 00 00 00 64 00 00 00 32
0020   80 10 00 e5 fe 28 00 00 01 01 08 0a 00 62 ef 94
0030   00 62 ef 93

# TCP RST packet (connection reset)
0000   45 00 00 28 1c 4d 40 00 40 06 b1 f3 c0 a8 01 64
0010   c0 a8 01 c8 d4 33 00 50 00 00 00 64 00 00 00 32
0020   80 14 00 00 00 00 00 00
EOF

text2pcap /tmp/tcp_rst.txt "$PCAP_DIR/tcp_rst_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: tcp_rst_clean.pcap${NC}"

# ============================================
# HTTP POST with Credentials
# ============================================
echo -e "${YELLOW}[*] Creating HTTP POST with credentials PCAP...${NC}"

cat > /tmp/http_post.txt << 'EOF'
# HTTP POST with credentials
0000   45 00 00 f4 1c 4e 40 00 40 06 b1 26 c0 a8 01 64
0010   5d b8 d8 22 d4 34 00 50 00 00 00 01 00 00 00 01
0020   80 18 00 e5 fe e8 00 00 01 01 08 0a 00 62 ef 95
0030   00 62 ef 94 50 4f 53 54 20 2f 6c 6f 67 69 6e 2e
0040   70 68 70 20 48 54 54 50 2f 31 2e 31 0d 0a 48 6f
0050   73 74 3a 20 77 77 77 2e 65 78 61 6d 70 6c 65 2e
0060   63 6f 6d 0d 0a 43 6f 6e 74 65 6e 74 2d 54 79 70
0070   65 3a 20 61 70 70 6c 69 63 61 74 69 6f 6e 2f 78
0080   2d 77 77 77 2d 66 6f 72 6d 2d 75 72 6c 65 6e 63
0090   6f 64 65 64 0d 0a 43 6f 6e 74 65 6e 74 2d 4c 65
00a0   6e 67 74 68 3a 20 33 35 0d 0a 0d 0a 75 73 65 72
00b0   6e 61 6d 65 3d 61 64 6d 69 6e 26 70 61 73 73 77
00c0   6f 72 64 3d 50 61 73 73 77 6f 72 64 31 32 33 21
EOF

text2pcap /tmp/http_post.txt "$PCAP_DIR/http_credentials_clean.pcap" 2>/dev/null
echo -e "${GREEN}[+] Created: http_credentials_clean.pcap${NC}"

# Cleanup temp files
rm /tmp/tcp_handshake.txt /tmp/http_get.txt /tmp/icmp_ping.txt /tmp/arp.txt /tmp/dns.txt /tmp/tcp_rst.txt /tmp/http_post.txt 2>/dev/null || true

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}Clean PCAPs Created Successfully!${NC}"
echo -e "${GREEN}========================================${NC}\n"

ls -lh "$PCAP_DIR"/*_clean.pcap 2>/dev/null

echo -e "\n${YELLOW}These PCAPs contain clean, predictable traffic for learning${NC}"
echo -e "${YELLOW}Perfect for students to analyze without distractions${NC}\n"
