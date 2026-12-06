#!/usr/bin/env python3
"""
ARP Scanner - Network Host Discovery
Discovers live hosts on local network using ARP
"""

from scapy.all import Ether, ARP, srp, conf
import sys

# Disable verbose output
conf.verb = 0

def arp_scan(network):
    """
    Scan network using ARP requests
    network: Network in CIDR notation (e.g., "192.168.1.0/24")
    """
    print(f"[*] Scanning {network}...")
    print("[*] This may take a moment...\n")

    # Create ARP request packet
    # Broadcast to all hosts asking "Who has this IP?"
    arp_request = Ether(dst="ff:ff:ff:ff:ff:ff")/ARP(pdst=network)

    # Send packet and capture responses
    # srp = send/receive at layer 2 (Ethernet)
    answered, unanswered = srp(arp_request, timeout=2, verbose=False)

    # Process responses
    hosts = []
    for sent, received in answered:
        hosts.append({
            'ip': received.psrc,
            'mac': received.hwsrc
        })

    return hosts

def identify_vendor(mac):
    """
    Identify MAC vendor from OUI (first 3 octets)
    This is simplified - real implementation would use OUI database
    """
    oui_db = {
        '00:0c:29': 'VMware',
        '00:50:56': 'VMware',
        '08:00:27': 'VirtualBox',
        '00:1c:42': 'Parallels',
        '52:54:00': 'QEMU/KVM',
        '00:16:3e': 'Xen',
        'b8:27:eb': 'Raspberry Pi',
        '00:11:22': 'Cisco',
        '00:1b:63': 'Apple',
    }

    oui = mac[:8].lower()
    return oui_db.get(oui, 'Unknown')

def print_results(hosts):
    """Print discovered hosts in formatted table"""
    if not hosts:
        print("✗ No hosts found")
        return

    print(f"{'='*70}")
    print(f"DISCOVERED HOSTS: {len(hosts)}")
    print(f"{'='*70}\n")

    # Header
    print(f"{'IP Address':<20} {'MAC Address':<20} {'Vendor':<20}")
    print(f"{'-'*70}")

    # Sort by IP address
    hosts_sorted = sorted(hosts, key=lambda x: tuple(map(int, x['ip'].split('.'))))

    # Print each host
    for host in hosts_sorted:
        vendor = identify_vendor(host['mac'])
        print(f"{host['ip']:<20} {host['mac']:<20} {vendor:<20}")

    print(f"\n[+] Total hosts found: {len(hosts)}")

def save_results(hosts, filename="arp_scan_results.txt"):
    """Save results to file"""
    with open(filename, 'w') as f:
        f.write("ARP Scan Results\n")
        f.write("="*70 + "\n\n")

        for host in hosts:
            vendor = identify_vendor(host['mac'])
            f.write(f"{host['ip']:<20} {host['mac']:<20} {vendor:<20}\n")

        f.write(f"\nTotal hosts: {len(hosts)}\n")

    print(f"\n[+] Results saved to {filename}")

def main():
    if len(sys.argv) < 2:
        print("Usage: sudo python3 04_arp_scanner.py <network>")
        print("\nExamples:")
        print("  sudo python3 04_arp_scanner.py 192.168.1.0/24")
        print("  sudo python3 04_arp_scanner.py 10.0.0.0/24")
        print("\nNote: Requires sudo for sending ARP packets")
        sys.exit(1)

    network = sys.argv[1]

    # Validate basic CIDR format
    if '/' not in network:
        print("Error: Network must be in CIDR notation (e.g., 192.168.1.0/24)")
        sys.exit(1)

    # Perform scan
    hosts = arp_scan(network)

    # Print results
    print_results(hosts)

    # Save results
    if hosts:
        save_results(hosts)

if __name__ == "__main__":
    main()
