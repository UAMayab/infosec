#!/bin/sh
# ============================================================
#  RECON-NODE — Simulated NIGHTCRAWLER reconnaissance vantage
#  Operation IRON CURTAIN — Summer 2026 Midterm
#
#  Tooling reflects NIGHTCRAWLER's documented TTPs (CipherWatch
#  threat-intel team's prior reporting):
#    nmap   — port and service enumeration
#    nikto  — web vulnerability scanning
#    hping3 — packet-level probes / flood testing
#    ftp    — banner grab + anonymous login attempt
# ============================================================
set -e

echo ">>> [recon-node] Starting provisioning..."

# ── Repos ──────────────────────────────────────────────────────────────────────
echo "http://dl-cdn.alpinelinux.org/alpine/v3.19/community" >> /etc/apk/repositories
apk update -q

# ── Core recon tools ───────────────────────────────────────────────────────────
apk add -q nmap nikto curl tcpdump iproute2 lftp

# Alpine packages nikto as nikto.pl — symlink for friendlier UX
ln -sf /usr/bin/nikto.pl /usr/local/bin/nikto 2>/dev/null || true

# ── hping3 — try community, fall back to edge/testing ─────────────────────────
apk add -q hping3 2>/dev/null || {
    echo "http://dl-cdn.alpinelinux.org/alpine/edge/testing" >> /etc/apk/repositories
    apk update -q
    apk add -q hping3 2>/dev/null || \
        echo "WARNING: hping3 unavailable. Use 'nmap --flood' as an alternative."
}

# ── Persistent route to the field segment via aegis-ids ───────────────────────
mkdir -p /etc/local.d
cat > /etc/local.d/routes.start << 'EOF'
#!/bin/sh
ip route add 192.168.50.0/24 via 10.0.1.10 2>/dev/null || true
EOF
chmod +x /etc/local.d/routes.start
rc-update add local default 2>/dev/null || true

# Apply immediately
ip route add 192.168.50.0/24 via 10.0.1.10 2>/dev/null || true

# ── MOTD: in-character recon node banner ───────────────────────────────────────
cat > /etc/motd << 'MOTD'

  ╔══════════════════════════════════════════════════════════════╗
  ║   RECON-NODE — NIGHTCRAWLER simulation                       ║
  ║                                                              ║
  ║   This host emulates the APT's reconnaissance phase.         ║
  ║   Run nmap, nikto, hping3, ftp from here against the         ║
  ║   AEGIS field portal (192.168.50.20). Your Snort sensor on   ║
  ║   aegis-ids should see and alert on this traffic.            ║
  ╚══════════════════════════════════════════════════════════════╝

MOTD

echo ">>> [recon-node] Provisioning complete."
echo "    Installed tools:"
command -v nmap    && echo "      nmap    : $(nmap --version 2>&1 | head -1)"    || true
command -v hping3  && echo "      hping3  : available"                            || true
command -v nikto   && echo "      nikto   : available"                            || true
command -v lftp    && echo "      lftp    : available"                            || true
echo "    Network interfaces:"
ip addr show
