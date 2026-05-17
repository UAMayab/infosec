#!/bin/sh
# ============================================================
#  AEGIS-FIELD-PORTAL — The asset under attack
#  Operation IRON CURTAIN — Summer 2026 Midterm
#
#  Hosts:
#    nginx  (port 80)  — AEGIS field tech portal
#    vsftpd (port 21)  — anonymous FTP enabled (legacy config)
#    sshd   (port 22)  — admin access
# ============================================================
set -e

echo ">>> [aegis-field-portal] Starting provisioning..."

# ── Repos ──────────────────────────────────────────────────────────────────────
echo "http://dl-cdn.alpinelinux.org/alpine/v3.19/community" >> /etc/apk/repositories
apk update -q

# ── Services ───────────────────────────────────────────────────────────────────
apk add -q nginx vsftpd openssh openrc

# ── nginx ──────────────────────────────────────────────────────────────────────
mkdir -p /var/www/html
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
  <title>AEGIS Field Tech Portal</title>
  <style>
    body { background:#fafbfc; color:#222; font-family:sans-serif; padding:40px; }
    h1   { color:#003366; }
    .box { border:1px solid #d0d4dc; background:#fff; padding:20px; max-width:560px; }
  </style>
</head>
<body>
  <div class="box">
    <h1>AEGIS Field Tech Portal</h1>
    <p>Internal portal for AEGIS Energy field engineering staff.</p>
    <p>Access is restricted to authorized personnel only. All activity
       is monitored and logged per AEGIS-SEC-POL-003.</p>
    <hr>
    <small>AEGIS Energy Authority &copy; 2026 | Portal v2.3</small>
  </div>
</body>
</html>
EOF

cat > /etc/nginx/http.d/default.conf << 'EOF'
server {
    listen 80 default_server;
    server_name _;
    root /var/www/html;
    index index.html;
    location / { try_files $uri $uri/ =404; }
}
EOF

rc-service nginx start
rc-update add nginx default

# ── vsftpd (anonymous enabled — legacy AEGIS config) ────────────────────────────
mkdir -p /var/ftp/pub
echo "AEGIS Field Tech — Authorized Access Only." > /var/ftp/pub/README.txt
echo "Note: anonymous access pending decommission per ticket AEGIS-2147." \
    > /var/ftp/pub/notice.txt

# Apply Alpine 3.19 vsftpd fixes preemptively (PAM file + seccomp + chroot perms)
mkdir -p /etc/pam.d
cat > /etc/pam.d/vsftpd << 'PAM'
auth    sufficient  pam_permit.so
account sufficient  pam_permit.so
session sufficient  pam_permit.so
PAM

cat > /etc/vsftpd/vsftpd.conf << 'EOF'
listen=YES
anonymous_enable=YES
local_enable=YES
write_enable=NO
anon_root=/var/ftp
anon_max_rate=0
xferlog_enable=YES
connect_from_port_20=YES
pam_service_name=vsftpd
ftpd_banner=AEGIS Field Tech FTP -- Authorized Access Only
# Alpine 3.19 vsftpd compat — see feedback_alpine_bugs.md
seccomp_sandbox=NO
EOF

# Chroot dir must not be writable by owner — vsftpd refuses otherwise
chmod 555 /var/ftp
chmod 755 /var/ftp/pub
chown -R ftp:ftp /var/ftp

rc-service vsftpd start
rc-update add vsftpd default

# ── SSH ────────────────────────────────────────────────────────────────────────
rc-service sshd start
rc-update add sshd default

# ── Persistent route back to the recon segment via aegis-ids ───────────────────
mkdir -p /etc/local.d
cat > /etc/local.d/routes.start << 'EOF'
#!/bin/sh
ip route add 10.0.1.0/24 via 192.168.50.10 2>/dev/null || true
EOF
chmod +x /etc/local.d/routes.start
rc-update add local default 2>/dev/null || true

# Apply immediately (for this provisioning session)
ip route add 10.0.1.0/24 via 192.168.50.10 2>/dev/null || true

echo ">>> [aegis-field-portal] Provisioning complete."
echo "    Running services: nginx (80), vsftpd (21), sshd (22)"
echo "    Network interfaces:"
ip addr show
