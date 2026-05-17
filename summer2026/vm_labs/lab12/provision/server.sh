#!/bin/bash
set -e

echo ">>> [lab12] Provisioning BOSPHORUS Collective web server..."

apt-get update -qq
apt-get install -y apache2 curl tcpdump net-tools openssl nmap

# Ensure Apache is running and enabled
systemctl enable apache2
systemctl start apache2

# Deploy the BOSPHORUS Collective landing page (HTTP — insecure, by design)
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>BOSPHORUS Collective — Internal Portal</title>
  <style>
    body { font-family: monospace; background: #0c1422; color: #6df0c8; padding: 40px; }
    h1   { color: #f0c869; }
    p    { color: #b6c3d4; }
    .warn { color: #ff5566; border: 1px solid #ff5566; padding: 10px; margin-top: 20px; }
  </style>
</head>
<body>
  <h1>BOSPHORUS Collective — Internal Coordination Portal</h1>
  <p>Welcome, contributor. This portal is for authorized members only.</p>
  <p>Active contributors: <strong>22</strong></p>
  <p>Next publication window: <strong>48 hours</strong></p>
  <p>Secure drop: <strong>tips@bosphorus.internal</strong></p>
  <div class="warn">
    ⚠ WARNING: This site is running over HTTP. All traffic is unencrypted.
    Contact your security operative immediately.
  </div>
</body>
</html>
EOF

# Create the protected contact page (used for the plaintext demo)
cat > /var/www/html/contacts.html << 'EOF'
<!DOCTYPE html>
<html>
<head><title>BOSPHORUS — Source Registry</title></head>
<body style="font-family:monospace;background:#0c1422;color:#6df0c8;padding:40px;">
  <h2>Source Registry — CLASSIFIED</h2>
  <ul>
    <li>Source MARMARA — Customs official, Port of Mersin</li>
    <li>Source GALATA — Financial whistleblower, Istanbul</li>
    <li>Source ANATOLIA — Ministry archivist, Ankara</li>
  </ul>
</body>
</html>
EOF

echo ">>> [lab12] Provisioning complete."
echo "    Apache:  $(apache2 -v 2>&1 | head -1)"
echo "    OpenSSL: $(openssl version)"
echo "    nmap:    $(nmap --version 2>&1 | head -1)"
echo ""
echo "    HTTP site:  http://localhost  (or http://localhost:8080 from host)"
echo "    HTTPS:      Not configured yet — student configures this as part of the lab"
