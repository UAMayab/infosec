#!/usr/bin/env python3
"""
Simple ICMP Ping using Scapy
Beginner example - Section B starter script
"""

from scapy.all import IP, ICMP, sr1
import sys

def ping(target):
    """
    Send ICMP echo request to target
    Returns True if host is up, False otherwise
    """
    print(f"[*] Pinging {target}...")

    # Create ICMP echo request packet
    packet = IP(dst=target)/ICMP()

    # Send packet and wait for response (timeout 2 seconds)
    response = sr1(packet, timeout=2, verbose=False)

    if response:
        print(f"✓ {target} is UP")
        print(f"  └─ TTL: {response.ttl}")
        print(f"  └─ Response time: {response.time:.3f}s")
        return True
    else:
        print(f"✗ {target} is DOWN or not responding to ICMP")
        return False

def main():
    # Check command-line arguments
    if len(sys.argv) != 2:
        print("Usage: sudo python3 01_simple_ping.py <target>")
        print("Example: sudo python3 01_simple_ping.py 8.8.8.8")
        sys.exit(1)

    target = sys.argv[1]
    ping(target)

if __name__ == "__main__":
    main()
