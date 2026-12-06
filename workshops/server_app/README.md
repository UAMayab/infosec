# Message Server

A Python-based TCP server that receives and logs messages from multiple netcat clients concurrently.

## Quick Start

### Start the Server
```bash
python3 message_server.py
```

### Send a Message
```bash
echo "TeamA\$Hello World" | nc localhost 9999
```

### Connect Interactively
```bash
nc localhost 9999
```
Then type: `TeamA$Your message here`

## Message Format
```
<Team ID>$<Message>
```

**Examples:**
- `TeamA$Hello from Team A`
- `Team1$Mission accomplished`
- `RedTeam$Status update received`

## Features
- ✅ Concurrent client connections
- ✅ Real-time terminal output
- ✅ Automatic logging to `messages.log`
- ✅ Client acknowledgment responses
- ✅ Thread-safe operation

## Log Format
```
Feb 10, 2026 2:31:05 PM, TeamA, Hello from Team A
Feb 10, 2026 2:31:12 PM, TeamB, Testing the server
Feb 10, 2026 2:32:45 PM, Team5, Multiple teams can connect
```

## Configuration
| Setting | Default | Description |
|---------|---------|-------------|
| Host | `0.0.0.0` | Listen on all interfaces |
| Port | `9999` | TCP port |
| Log File | `messages.log` | Output file |
| Buffer Size | `4096` bytes | Max message size |

## Documentation
📖 See [SERVER_MANUAL.md](SERVER_MANUAL.md) for comprehensive documentation including:
- Detailed setup instructions
- Testing procedures
- Troubleshooting guide
- Advanced usage examples

## Requirements
- Python 3.6+
- netcat (`nc`)

## Testing Multiple Clients
Open multiple terminals and connect simultaneously:

**Terminal 1:**
```bash
nc localhost 9999
TeamA$Message from Team A
```

**Terminal 2:**
```bash
nc localhost 9999
TeamB$Message from Team B
```

**Terminal 3:**
```bash
nc localhost 9999
TeamC$Message from Team C
```

All messages will be logged and displayed on the server terminal in real-time!

## Stop the Server
Press **Ctrl+C** in the server terminal.

## View Logs
```bash
# View all logs
cat messages.log

# Monitor in real-time
tail -f messages.log

# Search for specific team
grep "TeamA" messages.log
```

## License
Open source - use freely for educational and testing purposes.
