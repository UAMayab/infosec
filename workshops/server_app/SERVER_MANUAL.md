# Message Server Manual

## Table of Contents
1. [Overview](#overview)
2. [Requirements](#requirements)
3. [Server Setup](#server-setup)
4. [Starting the Server](#starting-the-server)
5. [Client Connections](#client-connections)
6. [Message Format](#message-format)
7. [Testing the Server](#testing-the-server)
8. [Log File Format](#log-file-format)
9. [Troubleshooting](#troubleshooting)
10. [Advanced Usage](#advanced-usage)

---

## Overview

The Message Server is a Python-based TCP server that receives messages from multiple netcat clients concurrently. It parses incoming messages, logs them to a file with timestamps, and displays them in real-time on the terminal.

**Key Features:**
- Concurrent client connections (multi-threaded)
- Real-time message logging to file
- Terminal output for monitoring
- Client acknowledgment responses
- Easy testing with netcat

---

## Requirements

- **Python 3.6+**
- **netcat** (usually pre-installed on Linux/Mac)
- Network access to port 9999

**Check if netcat is installed:**
```bash
nc -h
```

If not installed:
```bash
# Ubuntu/Debian
sudo apt-get install netcat

# macOS (using Homebrew)
brew install netcat
```

---

## Server Setup

### 1. File Location
The server script is located at:
```
/home/mguirao/code/infosec/message_server.py
```

### 2. Configuration
The server is configured with the following defaults:

| Setting | Value | Description |
|---------|-------|-------------|
| **Host** | `0.0.0.0` | Listens on all network interfaces |
| **Port** | `9999` | TCP port for client connections |
| **Log File** | `messages.log` | Output file for message logs |
| **Buffer Size** | `4096` bytes | Maximum message size per receive |

To modify these settings, edit the configuration section in `message_server.py`:
```python
HOST = '0.0.0.0'
PORT = 9999
LOG_FILE = 'messages.log'
BUFFER_SIZE = 4096
```

---

## Starting the Server

### Method 1: Direct Execution
```bash
cd /home/mguirao/code/infosec
python3 message_server.py
```

### Method 2: Execute Script Directly
```bash
/home/mguirao/code/infosec/message_server.py
```

### Expected Output
```
2026-02-10 14:30:45,123 - INFO - Server listening on 0.0.0.0:9999
2026-02-10 14:30:45,124 - INFO - Logging messages to messages.log
2026-02-10 14:30:45,125 - INFO - Press Ctrl+C to stop the server
```

### Stopping the Server
Press **Ctrl+C** to gracefully shutdown the server.

---

## Client Connections

### Connecting with Netcat

**Interactive Mode (Recommended for Testing):**
```bash
nc localhost 9999
```
Or if connecting from another machine:
```bash
nc <server-ip> 9999
```

**Non-Interactive Mode (Single Message):**
```bash
echo "TeamA\$Hello World" | nc localhost 9999
```

### Multiple Concurrent Clients
Open multiple terminal windows and connect simultaneously:

**Terminal 1:**
```bash
nc localhost 9999
```

**Terminal 2:**
```bash
nc localhost 9999
```

**Terminal 3:**
```bash
nc localhost 9999
```

All clients can send messages concurrently without blocking each other.

---

## Message Format

### Required Format
```
<Team ID>$<Message>
```

- **Team ID**: Identifier for the team/client (no spaces recommended)
- **$**: Dollar sign separator (required)
- **Message**: The actual message content (can contain spaces)

### Valid Examples
```
TeamA$Hello from Team A
Team1$This is our first message
RedTeam$Mission accomplished
Alpha$Status update: All systems go
```

### Invalid Examples
```
TeamA Hello               # Missing $ separator → Logged as UNKNOWN team
TeamB                     # No message content → Logged as UNKNOWN team
$Message only             # Missing Team ID → Team ID will be empty
```

### Server Response
After each message, the server sends back an acknowledgment:
```
Message received from team <Team ID>
```

---

## Testing the Server

### Test 1: Basic Single Message
1. Start the server:
```bash
python3 /home/mguirao/code/infosec/message_server.py
```

2. In another terminal, send a test message:
```bash
echo "TestTeam\$Hello Server" | nc localhost 9999
```

3. **Expected Server Output:**
```
[Feb 10, 2026 2:31:05 PM] Team: TestTeam | Message: Hello Server
2026-02-10 14:31:05,789 - INFO - Logged message from team 'TestTeam': Hello Server
```

4. **Expected Client Output:**
```
Message received from team TestTeam
```

### Test 2: Interactive Session
1. Start the server (if not already running)

2. Connect with netcat:
```bash
nc localhost 9999
```

3. Type messages (press Enter after each):
```
TeamA$First message
TeamA$Second message
TeamB$Message from another team
```

4. You'll see acknowledgments after each message:
```
Message received from team TeamA
Message received from team TeamA
Message received from team TeamB
```

5. Exit the client with **Ctrl+C** or **Ctrl+D**

### Test 3: Multiple Concurrent Clients
1. Start the server

2. **Terminal 1** - Connect as Team Alpha:
```bash
nc localhost 9999
```
Send: `Alpha$Alpha team checking in`

3. **Terminal 2** - Connect as Team Bravo:
```bash
nc localhost 9999
```
Send: `Bravo$Bravo team ready`

4. **Terminal 3** - Connect as Team Charlie:
```bash
nc localhost 9999
```
Send: `Charlie$Charlie team on standby`

5. All messages should appear on the server terminal in real-time

### Test 4: Stress Test (Multiple Messages)
Create a test script:
```bash
#!/bin/bash
for i in {1..10}; do
    echo "Team$i\$Message number $i" | nc localhost 9999 &
done
wait
```

Save as `test_stress.sh`, make executable, and run:
```bash
chmod +x test_stress.sh
./test_stress.sh
```

### Test 5: Special Characters
Test messages with special characters:
```bash
echo "TeamSpecial\$Message with spaces and !@#\$%^&*() symbols" | nc localhost 9999
```

**Note:** Escape the dollar sign in shell commands!

---

## Log File Format

### File Location
By default: `messages.log` in the same directory as the server script

### Format
```
<timestamp>, <team_id>, <message>
```

### Example Log Entries
```
Feb 10, 2026 2:31:05 PM, TeamA, Hello from Team A
Feb 10, 2026 2:31:12 PM, TeamB, Testing the server
Feb 10, 2026 2:31:45 PM, Team5, Multiple teams can connect
Feb 10, 2026 2:32:01 PM, Alpha, Mission status: Complete
```

### Viewing Logs

**View entire log file:**
```bash
cat messages.log
```

**View last 10 entries:**
```bash
tail -n 10 messages.log
```

**Monitor logs in real-time:**
```bash
tail -f messages.log
```

**Search for specific team:**
```bash
grep "TeamA" messages.log
```

**Count messages per team:**
```bash
cut -d',' -f2 messages.log | sort | uniq -c
```

---

## Troubleshooting

### Server Won't Start

**Problem:** `Address already in use`
```
OSError: [Errno 98] Address already in use
```

**Solution:** Port 9999 is already in use. Find and kill the process:
```bash
sudo lsof -i :9999
kill <PID>
```

Or change the port in `message_server.py`.

---

### Cannot Connect from Client

**Problem:** `Connection refused`

**Solutions:**
1. Verify server is running:
```bash
ps aux | grep message_server.py
```

2. Check if port is listening:
```bash
sudo netstat -tlnp | grep 9999
```

3. Check firewall rules:
```bash
sudo ufw status
sudo ufw allow 9999/tcp
```

---

### Messages Not Being Logged

**Problem:** Messages appear on terminal but not in log file

**Solutions:**
1. Check file permissions:
```bash
ls -l messages.log
chmod 644 messages.log
```

2. Check disk space:
```bash
df -h
```

3. Verify log file path in server output

---

### Special Characters in Messages

**Problem:** Dollar sign in message breaks parsing

**Solution:** The first `$` is used as separator. Everything after it is treated as the message:
```
Team1$Price is $100   # ✓ Works correctly
                      # Team: "Team1"
                      # Message: "Price is $100"
```

---

## Advanced Usage

### Running Server in Background

**Using nohup:**
```bash
nohup python3 message_server.py > server.out 2>&1 &
```

**View output:**
```bash
tail -f server.out
```

**Stop server:**
```bash
ps aux | grep message_server.py
kill <PID>
```

---

### Using systemd (Linux Service)

Create service file `/etc/systemd/system/message-server.service`:
```ini
[Unit]
Description=Message Server
After=network.target

[Service]
Type=simple
User=mguirao
WorkingDirectory=/home/mguirao/code/infosec
ExecStart=/usr/bin/python3 /home/mguirao/code/infosec/message_server.py
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

**Enable and start:**
```bash
sudo systemctl daemon-reload
sudo systemctl enable message-server
sudo systemctl start message-server
```

**Check status:**
```bash
sudo systemctl status message-server
```

---

### Remote Connections

To allow connections from other machines:

1. Server is already configured to listen on `0.0.0.0` (all interfaces)

2. Get server IP address:
```bash
hostname -I
```

3. Connect from remote client:
```bash
nc <server-ip> 9999
```

4. Ensure firewall allows port 9999:
```bash
sudo ufw allow 9999/tcp
```

---

### Automated Message Sending

**Python script example:**
```python
#!/usr/bin/env python3
import socket

def send_message(team_id, message, host='localhost', port=9999):
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    try:
        sock.connect((host, port))
        full_message = f"{team_id}${message}\n"
        sock.send(full_message.encode('utf-8'))
        response = sock.recv(1024).decode('utf-8')
        print(response)
    finally:
        sock.close()

# Usage
send_message("TeamAuto", "Automated message from Python")
```

**Bash script example:**
```bash
#!/bin/bash
TEAM_ID="TeamBash"
MESSAGE="Automated message from Bash"

echo "${TEAM_ID}\$${MESSAGE}" | nc localhost 9999
```

---

### Log Rotation

To prevent log file from growing too large, set up log rotation:

Create `/etc/logrotate.d/message-server`:
```
/home/mguirao/code/infosec/messages.log {
    daily
    rotate 7
    compress
    missingok
    notifempty
}
```

---

## Quick Reference Card

### Server Commands
```bash
# Start server
python3 message_server.py

# Stop server
Ctrl+C

# Run in background
nohup python3 message_server.py &
```

### Client Commands
```bash
# Interactive connection
nc localhost 9999

# Single message
echo "Team\$Message" | nc localhost 9999

# Disconnect
Ctrl+C or Ctrl+D
```

### Log Commands
```bash
# View logs
cat messages.log

# Live monitoring
tail -f messages.log

# Search logs
grep "TeamA" messages.log
```

### Message Format
```
<TeamID>$<Message>
```

---

## Support

For issues or questions:
- Check server logs for error messages
- Verify network connectivity with `ping` and `telnet`
- Ensure Python 3.6+ is installed: `python3 --version`
- Review the [Troubleshooting](#troubleshooting) section

---

**Document Version:** 1.0
**Last Updated:** February 10, 2026
**Server Version:** 1.0
