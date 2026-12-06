#!/bin/bash
# Master Script for tcpdump Workshop PCAP Setup
# Provides menu to generate different types of sample PCAPs

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

clear
echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                                                        ║${NC}"
echo -e "${CYAN}║       tcpdump Workshop - PCAP Setup Wizard             ║${NC}"
echo -e "${CYAN}║                                                        ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}\n"

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}[!] This script requires root privileges${NC}"
    echo -e "${YELLOW}[*] Please run with: sudo $0${NC}\n"
    exit 1
fi

PCAP_DIR="./sample_pcaps"

# Function to display menu
show_menu() {
    echo -e "${GREEN}Select PCAP generation method:${NC}\n"
    echo -e "${YELLOW}1)${NC} Quick Setup - Basic PCAPs (Recommended for beginners)"
    echo -e "   ${CYAN}Generates: Port scan, HTTP traffic, web browsing, ping, DNS${NC}"
    echo -e "   ${CYAN}Time: ~2-3 minutes | Network: Required${NC}\n"

    echo -e "${YELLOW}2)${NC} Advanced Setup - Complex Scenarios"
    echo -e "   ${CYAN}Generates: TCP resets, ARP, SMB, SSH, large transfers${NC}"
    echo -e "   ${CYAN}Time: ~3-5 minutes | Network: Required${NC}\n"

    echo -e "${YELLOW}3)${NC} Clean Examples - Pre-defined Traffic (No network needed)"
    echo -e "   ${CYAN}Generates: Perfect examples of each protocol${NC}"
    echo -e "   ${CYAN}Time: ~30 seconds | Network: Not required${NC}\n"

    echo -e "${YELLOW}4)${NC} Full Setup - All PCAPs (Complete workshop kit)"
    echo -e "   ${CYAN}Runs all generators for comprehensive coverage${NC}"
    echo -e "   ${CYAN}Time: ~5-10 minutes | Network: Required${NC}\n"

    echo -e "${YELLOW}5)${NC} Custom - Choose specific scenarios"
    echo -e "${YELLOW}6)${NC} Test existing PCAPs"
    echo -e "${YELLOW}7)${NC} Clean up - Remove all generated PCAPs"
    echo -e "${YELLOW}0)${NC} Exit\n"
}

# Function to test PCAPs
test_pcaps() {
    echo -e "\n${CYAN}Testing generated PCAPs...${NC}\n"

    if [ ! -d "$PCAP_DIR" ] || [ -z "$(ls -A $PCAP_DIR/*.pcap 2>/dev/null)" ]; then
        echo -e "${RED}[!] No PCAPs found in $PCAP_DIR${NC}"
        echo -e "${YELLOW}[*] Generate PCAPs first using options 1-4${NC}\n"
        return
    fi

    for pcap in "$PCAP_DIR"/*.pcap; do
        filename=$(basename "$pcap")
        packet_count=$(tcpdump -r "$pcap" 2>/dev/null | wc -l)
        file_size=$(du -h "$pcap" | cut -f1)

        if [ "$packet_count" -gt 0 ]; then
            echo -e "${GREEN}✓${NC} $filename - ${GREEN}$packet_count packets${NC} ($file_size)"
        else
            echo -e "${RED}✗${NC} $filename - ${RED}No packets${NC}"
        fi
    done

    echo -e "\n${CYAN}Sample commands to view PCAPs:${NC}"
    echo -e "tcpdump -r $PCAP_DIR/01_port_scan.pcap -nn"
    echo -e "tcpdump -r $PCAP_DIR/02_http_credentials.pcap -A\n"
}

# Function to clean up
cleanup_pcaps() {
    echo -e "\n${YELLOW}[!] This will delete all PCAPs in $PCAP_DIR${NC}"
    read -p "Are you sure? (yes/no): " confirm

    if [ "$confirm" = "yes" ]; then
        rm -rf "$PCAP_DIR"
        echo -e "${GREEN}[+] Cleaned up $PCAP_DIR${NC}\n"
    else
        echo -e "${CYAN}[*] Cancelled${NC}\n"
    fi
}

# Function to show custom menu
custom_menu() {
    echo -e "\n${GREEN}Select scenarios to generate:${NC}\n"
    echo -e "${YELLOW}1)${NC} Port Scan (Use Case 1)"
    echo -e "${YELLOW}2)${NC} HTTP Credentials + Web Attacks (Use Case 2)"
    echo -e "${YELLOW}3)${NC} TCP Connection Issues (Use Case 3)"
    echo -e "${YELLOW}4)${NC} Protocol Basics (TCP handshake, ICMP, DNS)"
    echo -e "${YELLOW}5)${NC} All of the above"
    echo -e "${YELLOW}0)${NC} Back to main menu\n"

    read -p "Enter choice: " custom_choice

    case $custom_choice in
        1)
            echo -e "\n${GREEN}Generating Port Scan PCAP...${NC}"
            generate_port_scan
            ;;
        2)
            echo -e "\n${GREEN}Generating HTTP Attack PCAPs...${NC}"
            generate_http_attacks
            ;;
        3)
            echo -e "\n${GREEN}Generating TCP Issues PCAPs...${NC}"
            generate_tcp_issues
            ;;
        4)
            echo -e "\n${GREEN}Generating Protocol Basics...${NC}"
            bash create_text2pcap_samples.sh
            ;;
        5)
            echo -e "\n${GREEN}Generating all scenarios...${NC}"
            bash generate_sample_pcaps.sh
            ;;
        0)
            return
            ;;
        *)
            echo -e "${RED}Invalid option${NC}"
            ;;
    esac
}

# Individual generation functions
generate_port_scan() {
    mkdir -p "$PCAP_DIR"
    read -p "Enter target IP for scan [192.168.1.100]: " target_ip
    target_ip=${target_ip:-192.168.1.100}

    tcpdump -i any -w "$PCAP_DIR/01_port_scan.pcap" "host $target_ip" 2>/dev/null &
    TCPDUMP_PID=$!
    sleep 2

    nmap -sS "$target_ip" -p 21,22,23,25,80,110,143,443,445,3306,3389 -T4 >/dev/null 2>&1 || true
    sleep 2

    kill $TCPDUMP_PID 2>/dev/null || true
    wait $TCPDUMP_PID 2>/dev/null || true

    echo -e "${GREEN}[+] Created: $PCAP_DIR/01_port_scan.pcap${NC}\n"
}

generate_http_attacks() {
    mkdir -p "$PCAP_DIR"

    tcpdump -i any -w "$PCAP_DIR/02_http_credentials.pcap" "port 80" 2>/dev/null &
    TCPDUMP_PID=$!
    sleep 2

    curl -s -X POST http://httpbin.org/post -d "username=admin&password=Password123!" -m 5 >/dev/null 2>&1 || true
    curl -s "http://httpbin.org/get?id=1'+OR+'1'='1" -m 5 >/dev/null 2>&1 || true

    sleep 2
    kill $TCPDUMP_PID 2>/dev/null || true
    wait $TCPDUMP_PID 2>/dev/null || true

    echo -e "${GREEN}[+] Created: $PCAP_DIR/02_http_credentials.pcap${NC}\n"
}

generate_tcp_issues() {
    mkdir -p "$PCAP_DIR"

    cat > /tmp/reset_server.py << 'PYEOF'
import socket, time
server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind(('0.0.0.0', 8888))
server.listen(5)
for i in range(2):
    client, addr = server.accept()
    time.sleep(0.1)
    client.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER, bytes([1, 0, 0, 0, 0, 0, 0, 0]))
    client.close()
server.close()
PYEOF

    tcpdump -i any -w "$PCAP_DIR/07_tcp_resets.pcap" "port 8888" 2>/dev/null &
    TCPDUMP_PID=$!
    sleep 2

    python3 /tmp/reset_server.py &
    SERVER_PID=$!
    sleep 2

    nc localhost 8888 2>/dev/null || true
    sleep 1

    kill $SERVER_PID 2>/dev/null || true
    kill $TCPDUMP_PID 2>/dev/null || true
    wait $TCPDUMP_PID 2>/dev/null || true

    rm /tmp/reset_server.py

    echo -e "${GREEN}[+] Created: $PCAP_DIR/07_tcp_resets.pcap${NC}\n"
}

# Main loop
while true; do
    show_menu
    read -p "Enter your choice [1-7, 0 to exit]: " choice

    case $choice in
        1)
            echo -e "\n${CYAN}Running Quick Setup...${NC}\n"
            if [ -f "./generate_sample_pcaps.sh" ]; then
                bash generate_sample_pcaps.sh
            else
                echo -e "${RED}Error: generate_sample_pcaps.sh not found${NC}"
            fi
            read -p "Press Enter to continue..."
            clear
            ;;
        2)
            echo -e "\n${CYAN}Running Advanced Setup...${NC}\n"
            if [ -f "./generate_advanced_pcaps.sh" ]; then
                bash generate_advanced_pcaps.sh
            else
                echo -e "${RED}Error: generate_advanced_pcaps.sh not found${NC}"
            fi
            read -p "Press Enter to continue..."
            clear
            ;;
        3)
            echo -e "\n${CYAN}Creating Clean Examples...${NC}\n"
            if [ -f "./create_text2pcap_samples.sh" ]; then
                bash create_text2pcap_samples.sh
            else
                echo -e "${RED}Error: create_text2pcap_samples.sh not found${NC}"
            fi
            read -p "Press Enter to continue..."
            clear
            ;;
        4)
            echo -e "\n${CYAN}Running Full Setup...${NC}\n"
            [ -f "./generate_sample_pcaps.sh" ] && bash generate_sample_pcaps.sh
            [ -f "./generate_advanced_pcaps.sh" ] && bash generate_advanced_pcaps.sh
            [ -f "./create_text2pcap_samples.sh" ] && bash create_text2pcap_samples.sh
            echo -e "\n${GREEN}[+] Full setup complete!${NC}"
            read -p "Press Enter to continue..."
            clear
            ;;
        5)
            custom_menu
            read -p "Press Enter to continue..."
            clear
            ;;
        6)
            test_pcaps
            read -p "Press Enter to continue..."
            clear
            ;;
        7)
            cleanup_pcaps
            read -p "Press Enter to continue..."
            clear
            ;;
        0)
            echo -e "\n${GREEN}Thank you for using tcpdump Workshop Setup!${NC}"
            echo -e "${CYAN}Happy packet hunting! 🔍📡${NC}\n"
            exit 0
            ;;
        *)
            echo -e "\n${RED}Invalid option. Please try again.${NC}\n"
            sleep 2
            clear
            ;;
    esac
done
