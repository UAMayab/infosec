#!/usr/bin/env bash
set -euo pipefail

# ─────────────────────────────────────────────────────────
# DEAD RECKONING III — Memory Forensics
# Provision: plant malware, capture RAM, install Volatility 3
# ─────────────────────────────────────────────────────────

export DEBIAN_FRONTEND=noninteractive

echo "[*] Updating package lists..."
apt-get update -qq

echo "[*] Installing dependencies..."
apt-get install -y -qq python3 python3-pip python3-dev build-essential wget curl git

echo "[*] Installing Volatility 3..."
pip3 install -q volatility3

# Create the vol3 wrapper
cat > /usr/local/bin/vol3 << 'VOLEOF'
#!/bin/bash
python3 -m volatility3 "$@"
VOLEOF
chmod +x /usr/local/bin/vol3

echo "[*] Installing AVML (memory acquisition tool)..."
# Fetch the latest avml binary from GitHub releases
AVML_URL=$(curl -s https://api.github.com/repos/microsoft/avml/releases/latest \
           | grep -o '"browser_download_url": *"[^"]*avml"' \
           | grep -o 'https://[^"]*')
if [ -z "$AVML_URL" ]; then
    # Fallback to known stable release if API is unavailable
    AVML_URL="https://github.com/microsoft/avml/releases/download/v0.14.0/avml"
fi
wget -q "$AVML_URL" -O /usr/local/bin/avml
chmod +x /usr/local/bin/avml

mkdir -p /evidence /home/vagrant/workspace/dumps /home/vagrant/workspace/strings

# ─────────────────────────────────────────────────────────
# Plant the malware process
# Disguised as a Python monitoring agent with embedded C2 config
# ─────────────────────────────────────────────────────────
echo "[*] Planting NIGHTCRAWLER implant process..."

cat > /opt/.nightcrawler_agent << 'MALWARE'
#!/usr/bin/env python3
"""
CIPHERWATCH NIGHTCRAWLER — Persistent Agent v2.3
This process holds sensitive configuration in memory.
"""
import time, sys, os

# ── Embedded C2 configuration ──────────────────────────────
C2_HOST            = "172.16.200.47"
C2_PORT            = "8080"
C2_ENDPOINT        = "/beacon/checkin"
BEACON_INTERVAL    = "300"
OPERATION_ID       = "NIGHTCRAWLER_IMPLANT_v2.3"
IMPLANT_VERSION    = "2.3.1-release"

# ── Stolen credentials held in memory ─────────────────────
AEGIS_DB_PASS      = "4p7_m4573r_2026!"
AEGIS_DB_USER      = "aegis_admin"
AEGIS_DB_HOST      = "10.0.10.50"
AEGIS_APP_SECRET   = "jwt_s3cr3t_k3y_2026!"

# ── Persistence configuration ──────────────────────────────
PERSISTENCE_SVC    = "systemd-updaterd"
PERSISTENCE_PATH   = "/etc/systemd/system/systemd-updaterd.service"
ROOTKIT_MODULE     = "/tmp/.kernel_mod/rootkit.ko"
ROOTKIT_LOADER     = "/tmp/.kernel_mod/load.sh"
DROPPER_URL        = f"http://{C2_HOST}/stage3/rootkit.ko"

# ── Exfil staging ──────────────────────────────────────────
EXFIL_ARCHIVE      = "/tmp/.exfil/aegis_pack_20260529.tar.gz"
EXFIL_ENDPOINT     = f"http://{C2_HOST}:{C2_PORT}/collect"
EXFIL_KEY          = "AES256:cipherwatch:nightcrawler:2026"

# Keep all configuration active in process memory
_config = {
    "c2":         f"{C2_HOST}:{C2_PORT}",
    "op":         OPERATION_ID,
    "db_pass":    AEGIS_DB_PASS,
    "db_user":    AEGIS_DB_USER,
    "rootkit":    ROOTKIT_MODULE,
    "service":    PERSISTENCE_SVC,
    "exfil_key":  EXFIL_KEY,
    "endpoint":   EXFIL_ENDPOINT,
}

if __name__ == "__main__":
    # Simulate beacon loop
    while True:
        time.sleep(60)
MALWARE

chmod 700 /opt/.nightcrawler_agent

# Launch the malware process in the background
python3 /opt/.nightcrawler_agent &
MALWARE_PID=$!
echo "[*] Malware process launched — PID: $MALWARE_PID"

# Also create filesystem artifacts (evidence of malware activity)
mkdir -p /tmp/.kernel_mod /tmp/.exfil
echo "# NIGHTCRAWLER rootkit loader" > /tmp/.kernel_mod/load.sh
echo "insmod /tmp/.kernel_mod/rootkit.ko" >> /tmp/.kernel_mod/load.sh
chmod 700 /tmp/.kernel_mod/load.sh
touch /tmp/.kernel_mod/rootkit.ko  # empty placeholder — kernel module binary

# Create the persistence service file
cat > /etc/systemd/system/systemd-updaterd.service << 'SVCEOF'
[Unit]
Description=System Update Daemon (Redundant)
After=network.target

[Service]
Type=simple
ExecStart=/opt/.nightcrawler_agent
Restart=always
RestartSec=30

[Install]
WantedBy=multi-user.target
SVCEOF

# ─────────────────────────────────────────────────────────
# Capture memory with AVML
# Let the malware process settle in RAM first
# ─────────────────────────────────────────────────────────
echo "[*] Waiting for malware process to fully load into RAM..."
sleep 5

echo "[*] Capturing system memory with AVML — this takes a few minutes..."
avml /evidence/aegis_memory.lime
echo "[+] Memory capture complete: /evidence/aegis_memory.lime"

# Compute dump hash
DUMP_HASH=$(sha256sum /evidence/aegis_memory.lime | awk '{print $1}')
DUMP_SIZE=$(du -sh /evidence/aegis_memory.lime | cut -f1)

cat > /evidence/chain_of_custody.txt << EOF
================================================
  AEGIS ENERGY — MEMORY FORENSIC EVIDENCE LOG
================================================
Case Number:    CW-2026-0529-DFIR-MEM
Evidence Item:  aegis_memory.lime
Acquired By:    CipherWatch DFIR Team
Acquisition Date: 2026-05-29 04:30:00 UTC
Source:         aegis-web01 — live RAM capture (avml)
Format:         LiME (Linux Memory Extractor)
Size:           ${DUMP_SIZE}
Hash Algorithm: SHA-256
Hash Value:     ${DUMP_HASH}

Acquisition Notes:
  System was live (not powered down) during capture.
  Volatile state preserved. Malware process was running.
  Filesystem artifacts also preserved separately.

Chain of Custody:
  [1] Acquired from live system — Agent SPECTRE — 2026-05-29 04:30 UTC
  [2] Transferred to DFIR Lab — 2026-05-29 10:00 UTC
  [3] Assigned to investigator — PENDING
================================================
EOF

# Store malware PID for instructor reference (not shown to students directly)
echo "MALWARE_PID=$MALWARE_PID" > /evidence/.provision_meta
echo "MALWARE_PATH=/opt/.nightcrawler_agent" >> /evidence/.provision_meta
chmod 600 /evidence/.provision_meta

# ─────────────────────────────────────────────────────────
# Set up Volatility 3 symbol table auto-download helper
# ─────────────────────────────────────────────────────────
echo "[*] Configuring Volatility 3..."

# Pre-warm the Volatility 3 cache by running banners plugin
python3 -m volatility3 -f /evidence/aegis_memory.lime banners.Banners 2>/dev/null || true

# Create a convenience script that handles symbol auto-download
cat > /usr/local/bin/vol3-analyze << 'VOLSCRIPT'
#!/bin/bash
# Volatility 3 wrapper — pre-points at the AEGIS evidence dump
# Usage: vol3-analyze <plugin> [args]
# Example: vol3-analyze linux.pslist.PsList
echo "[vol3] Running: python3 -m volatility3 -f /evidence/aegis_memory.lime $*"
python3 -m volatility3 \
    -f /evidence/aegis_memory.lime \
    "$@" 2>&1
VOLSCRIPT
chmod +x /usr/local/bin/vol3-analyze

# ─────────────────────────────────────────────────────────
# Workspace and hints
# ─────────────────────────────────────────────────────────
cat > /home/vagrant/workspace/README.txt << 'WORKEOF'
DEAD RECKONING III — Your Workspace
=====================================
Memory dump:       /evidence/aegis_memory.lime   (LiME format)
CoC document:      /evidence/chain_of_custody.txt
Filesystem clues:  /tmp/.kernel_mod/, /etc/systemd/system/

Quick Reference:
  # Verify dump integrity
  sha256sum /evidence/aegis_memory.lime

  # Extract all printable strings (pipe to grep for targeted search)
  strings /evidence/aegis_memory.lime | grep "pattern"

  # Volatility 3 — list running processes
  vol3 -f /evidence/aegis_memory.lime linux.pslist.PsList

  # Volatility 3 — process tree
  vol3 -f /evidence/aegis_memory.lime linux.pstree.PsTree

  # Volatility 3 — command lines
  vol3 -f /evidence/aegis_memory.lime linux.cmdline.CmdLine

  # Volatility 3 — network connections
  vol3 -f /evidence/aegis_memory.lime linux.netstat.Netstat

  # Volatility 3 — identify OS/kernel
  vol3 -f /evidence/aegis_memory.lime banners.Banners

  # Manual string hunting
  strings /evidence/aegis_memory.lime | grep "172.16"
  strings /evidence/aegis_memory.lime | grep "AEGIS_DB"
  strings /evidence/aegis_memory.lime | grep "NIGHTCRAWLER"
  strings /evidence/aegis_memory.lime | grep "rootkit"
WORKEOF

chown -R vagrant:vagrant /home/vagrant/workspace/

echo "[+] DEAD RECKONING III provision complete."
echo "[+] Memory dump: /evidence/aegis_memory.lime ($DUMP_SIZE)"
echo "[+] SHA-256: $DUMP_HASH"
echo "[+] Malware PID was: $MALWARE_PID"
