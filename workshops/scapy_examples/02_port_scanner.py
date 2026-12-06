#!/usr/bin/env python3
"""
TCP SYN Port Scanner
Demonstrates packet crafting and analysis
"""

from scapy.all import IP, TCP, sr1, conf
import sys
import time

# Disable verbose output
conf.verb = 0

def scan_port(target, port, timeout=1):
    """
    Scan a single port using TCP SYN scan
    Returns: "Open", "Closed", or "Filtered"
    """
    # Create SYN packet
    syn_packet = IP(dst=target)/TCP(dport=port, flags="S")

    # Send and wait for response
    response = sr1(syn_packet, timeout=timeout, verbose=False)

    if response is None:
        return "Filtered"
    elif response.haslayer(TCP):
        if response[TCP].flags == "SA":  # SYN-ACK = Open
            # Send RST to gracefully close connection
            rst_packet = IP(dst=target)/TCP(dport=port, flags="R")
            sr1(rst_packet, timeout=1, verbose=False)
            return "Open"
        elif response[TCP].flags == "RA":  # RST-ACK = Closed
            return "Closed"

    return "Unknown"

def scan_ports(target, ports, delay=0.1):
    """
    Scan multiple ports
    delay: Time to wait between scans (be nice!)
    """
    print(f"\n{'='*50}")
    print(f"Scanning {target}")
    print(f"{'='*50}\n")

    results = {"Open": [], "Closed": [], "Filtered": []}

    for port in ports:
        print(f"[*] Scanning port {port}...", end=" ")
        status = scan_port(target, port)
        results[status].append(port)

        # Color-coded output
        if status == "Open":
            print(f"\033[92m{status}\033[0m")  # Green
        elif status == "Closed":
            print(f"\033[91m{status}\033[0m")  # Red
        else:
            print(f"\033[93m{status}\033[0m")  # Yellow

        time.sleep(delay)  # Rate limiting

    return results

def print_summary(results):
    """Print scan summary"""
    print(f"\n{'='*50}")
    print("SCAN SUMMARY")
    print(f"{'='*50}\n")

    print(f"Open ports ({len(results['Open'])}): {results['Open']}")
    print(f"Closed ports ({len(results['Closed'])}): {len(results['Closed'])}")
    print(f"Filtered ports ({len(results['Filtered'])}): {len(results['Filtered'])}")

def main():
    if len(sys.argv) < 3:
        print("Usage: sudo python3 02_port_scanner.py <target> <ports>")
        print("\nExamples:")
        print("  sudo python3 02_port_scanner.py 192.168.1.1 80,443,22")
        print("  sudo python3 02_port_scanner.py 192.168.1.1 1-100")
        sys.exit(1)

    target = sys.argv[1]
    port_arg = sys.argv[2]

    # Parse ports
    if ',' in port_arg:
        # Comma-separated: 80,443,22
        ports = [int(p.strip()) for p in port_arg.split(',')]
    elif '-' in port_arg:
        # Range: 1-100
        start, end = map(int, port_arg.split('-'))
        ports = list(range(start, end + 1))
    else:
        # Single port
        ports = [int(port_arg)]

    # Perform scan
    results = scan_ports(target, ports)
    print_summary(results)

if __name__ == "__main__":
    main()
