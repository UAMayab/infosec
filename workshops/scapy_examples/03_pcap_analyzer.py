#!/usr/bin/env python3
"""
PCAP File Analyzer
Demonstrates reading and analyzing packet captures
"""

from scapy.all import rdpcap, IP, TCP, UDP, ICMP, Raw
from collections import Counter, defaultdict
import sys

def analyze_pcap(filename):
    """Analyze PCAP file and extract statistics"""
    print(f"[*] Reading {filename}...")

    try:
        packets = rdpcap(filename)
    except FileNotFoundError:
        print(f"Error: File '{filename}' not found")
        sys.exit(1)
    except Exception as e:
        print(f"Error reading PCAP: {e}")
        sys.exit(1)

    print(f"[+] Loaded {len(packets)} packets\n")

    # Initialize statistics
    stats = {
        'total': len(packets),
        'protocols': Counter(),
        'src_ips': Counter(),
        'dst_ips': Counter(),
        'src_ports': Counter(),
        'dst_ports': Counter(),
        'conversations': Counter()
    }

    # Analyze each packet
    for pkt in packets:
        # Count protocols
        if pkt.haslayer(TCP):
            stats['protocols']['TCP'] += 1
            stats['src_ports'][pkt[TCP].sport] += 1
            stats['dst_ports'][pkt[TCP].dport] += 1
        elif pkt.haslayer(UDP):
            stats['protocols']['UDP'] += 1
            stats['src_ports'][pkt[UDP].sport] += 1
            stats['dst_ports'][pkt[UDP].dport] += 1
        elif pkt.haslayer(ICMP):
            stats['protocols']['ICMP'] += 1
        else:
            stats['protocols']['Other'] += 1

        # Count IPs
        if pkt.haslayer(IP):
            src = pkt[IP].src
            dst = pkt[IP].dst
            stats['src_ips'][src] += 1
            stats['dst_ips'][dst] += 1

            # Track conversations
            conversation = tuple(sorted([src, dst]))
            stats['conversations'][conversation] += 1

    return stats

def print_statistics(stats):
    """Print statistics in readable format"""
    print(f"{'='*70}")
    print("PCAP ANALYSIS RESULTS")
    print(f"{'='*70}\n")

    print(f"Total Packets: {stats['total']}\n")

    # Protocol distribution
    print("Protocol Distribution:")
    for proto, count in stats['protocols'].most_common():
        percentage = (count / stats['total']) * 100
        print(f"  {proto:<10} {count:>6} packets ({percentage:>5.1f}%)")

    # Top source IPs
    print(f"\nTop 10 Source IPs:")
    for ip, count in stats['src_ips'].most_common(10):
        print(f"  {ip:<20} {count:>6} packets")

    # Top destination IPs
    print(f"\nTop 10 Destination IPs:")
    for ip, count in stats['dst_ips'].most_common(10):
        print(f"  {ip:<20} {count:>6} packets")

    # Top destination ports
    print(f"\nTop 10 Destination Ports:")
    for port, count in stats['dst_ports'].most_common(10):
        service = get_service_name(port)
        print(f"  {port:<8} ({service:<12}) {count:>6} packets")

    # Top conversations
    print(f"\nTop 10 Conversations:")
    for conv, count in stats['conversations'].most_common(10):
        print(f"  {conv[0]} ↔ {conv[1]}: {count} packets")

def get_service_name(port):
    """Return common service name for port"""
    services = {
        20: "FTP-DATA", 21: "FTP", 22: "SSH", 23: "Telnet",
        25: "SMTP", 53: "DNS", 67: "DHCP", 68: "DHCP",
        80: "HTTP", 110: "POP3", 143: "IMAP", 443: "HTTPS",
        445: "SMB", 3306: "MySQL", 3389: "RDP", 8080: "HTTP-ALT"
    }
    return services.get(port, "Unknown")

def detect_anomalies(stats):
    """Detect potential security issues"""
    print(f"\n{'='*70}")
    print("SECURITY ANALYSIS")
    print(f"{'='*70}\n")

    findings = []

    # Check for port scanning
    dst_ports_count = len(stats['dst_ports'])
    if dst_ports_count > 10:
        findings.append(f"⚠️  Many destination ports ({dst_ports_count}) - possible port scan")

    # Check for single IP generating lots of traffic
    if stats['src_ips']:
        top_src = stats['src_ips'].most_common(1)[0]
        if top_src[1] > stats['total'] * 0.5:
            findings.append(f"⚠️  Single source IP ({top_src[0]}) generates >50% of traffic")

    # Check for unusual ports
    uncommon_ports = [p for p in stats['dst_ports'].keys() if p > 10000]
    if uncommon_ports:
        findings.append(f"ℹ️  Uncommon high ports detected: {uncommon_ports[:5]}")

    if findings:
        for finding in findings:
            print(finding)
    else:
        print("✓ No obvious anomalies detected")

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 03_pcap_analyzer.py <pcap_file>")
        print("Example: python3 03_pcap_analyzer.py capture.pcap")
        sys.exit(1)

    filename = sys.argv[1]

    # Analyze
    stats = analyze_pcap(filename)

    # Print results
    print_statistics(stats)

    # Security analysis
    detect_anomalies(stats)

    print()  # Final newline

if __name__ == "__main__":
    main()
