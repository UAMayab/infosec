# Operation DEAD RECKONING III — Memory Forensics

> **Classification:** CipherWatch Intelligence — DFIR Cell  
> **Case:** CW-2026-0529-AEGIS-MEM  
> **Difficulty:** Intermediate  
> **Estimated Time:** 3–4 hours

---

## Mission Brief

The disk is imaged. The logs are parsed. But there is one piece of evidence that exists
nowhere on disk, nowhere in any log file, and disappears the instant someone pulls the plug.

RAM.

At 04:30 UTC, before the AEGIS Energy server was powered down, our team ran a live memory
acquisition using AVML. The resulting dump — `aegis_memory.lime` — is a snapshot of every
process, every network connection, every variable, every credential that was alive in that
server's RAM at the moment of capture.

The malware was still running. Its configuration is in that dump.
Your job: find it.

---

## Learning Objectives

By the end of this workshop you will:

- Understand why RAM is the most volatile and valuable forensic artifact
- Verify memory dump integrity with cryptographic hashing
- Extract embedded strings from a LiME memory dump using `strings` and `grep`
- Use Volatility 3 to analyze process lists, command lines, and network connections
- Understand how malware hides in process memory and what artifacts it leaves
- Correlate memory findings with filesystem artifacts for a complete picture

---

## Background: Why Memory Matters

When an attacker runs malware on your system, the disk tells you what files exist.
The logs tell you what commands ran. But **RAM tells you what was actually running
at the moment of capture** — including:

- Encryption keys (never stored on disk)
- Credentials passed via environment variables or in-memory config
- Network connections that weren't logged
- Injected code that modifies running processes without touching disk
- Fileless malware that lives entirely in RAM

The LiME format (Linux Memory Extractor) is the standard for Linux RAM captures.
Volatility 3 is the industry-standard tool for analyzing these dumps.

```
Physical RAM layout:
  ┌─────────────────────────────────────────────┐
  │ kernel space: OS, drivers, kernel structs   │
  │─────────────────────────────────────────────│
  │ user space: process 1 memory map            │
  │ user space: process 2 memory map            │
  │ user space: [malware process] memory map ◄  │
  │         └── C2 config, credentials,         │
  │             operation strings live here      │
  └─────────────────────────────────────────────┘
```

---

## Setup

```bash
cd summer2026/digital_forensics/workshop3_memory/
vagrant up
vagrant ssh
```

**Warning:** Provision takes 8–15 minutes. AVML captures the full 4GB VM RAM.
The dump file is ~2–3GB. Make sure you have 10GB+ free on your host.

When ready:
```bash
ls -lh /evidence/
cat /evidence/chain_of_custody.txt
```

---

## Part 1 — Establish Integrity

```bash
sha256sum /evidence/aegis_memory.lime
cat /evidence/chain_of_custody.txt | grep "Hash Value"
```

Do the hashes match? If not, the evidence is compromised and cannot be used.

> **FLAG 1:** Record the SHA-256 of `aegis_memory.lime`.
> Does it match the chain of custody document? (Yes/No)

---

## Part 2 — Identify the System

Before analyzing content, know what you are looking at. Volatility 3's `banners` plugin
extracts the Linux kernel banner string from memory.

```bash
vol3 -f /evidence/aegis_memory.lime banners.Banners
```

This tells you:
- Linux kernel version
- CPU architecture
- Compilation timestamp
- Distribution

You can also run:
```bash
strings /evidence/aegis_memory.lime | grep "Linux version" | head -5
```

> **FLAG 2:** What is the Linux kernel version running on this system?

---

## Part 3 — Process Discovery

A running process leaves its entire memory space in the dump. Volatility 3 reconstructs
the kernel's process table from raw memory.

```bash
# List all running processes at capture time
vol3 -f /evidence/aegis_memory.lime linux.pslist.PsList

# Process tree (shows parent–child relationships)
vol3 -f /evidence/aegis_memory.lime linux.pstree.PsTree
```

Scan the output for anything suspicious:
- Processes with unusual names
- Processes with unexpected parent processes (PID/PPID relationships)
- Python interpreters running as root or with unusual command lines

```bash
# Extract command lines for all processes
vol3 -f /evidence/aegis_memory.lime linux.cmdline.CmdLine
```

**Hunting hint:** Look for processes with command lines pointing to hidden files
(paths starting with `.` in unusual directories like `/opt` or `/tmp`).

> **FLAG 3:** What is the full command line of the malicious process?
> (Report the path to the script it is executing)

---

## Part 4 — Credential Extraction

The malware held stolen credentials in its process memory. Use `strings` on the full
dump and filter for credential patterns.

```bash
# Targeted string extraction
strings /evidence/aegis_memory.lime | grep "AEGIS_DB"
strings /evidence/aegis_memory.lime | grep "4p7_"
strings /evidence/aegis_memory.lime | grep "admin.*2026"
```

Credentials in memory often appear as key=value pairs or in configuration-like blocks.
Scan broadly, then narrow down.

```bash
# Broader search for credential patterns
strings /evidence/aegis_memory.lime | grep -E "(password|passwd|secret|key|token).*2026"
```

> **FLAG 4:** What is the value of the `AEGIS_DB_PASS` credential found in memory?

---

## Part 5 — C2 Infrastructure

The malware maintains a connection to its Command and Control (C2) server.
Find both the network connection and the embedded C2 configuration in memory.

```bash
# Volatility 3 — network connections (may require symbol download, be patient)
vol3 -f /evidence/aegis_memory.lime linux.netstat.Netstat

# Manual string hunting for IP patterns in the dump
strings /evidence/aegis_memory.lime | grep -E "^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}:[0-9]+" | sort -u

# Hunt for the specific network the C2 is on (172.16.x.x is a private range)
strings /evidence/aegis_memory.lime | grep "172.16"
```

> **FLAG 5:** What is the C2 address in `IP:PORT` format?

---

## Part 6 — Operation Intelligence

The malware contains an operation identifier string. Find it.

```bash
strings /evidence/aegis_memory.lime | grep "NIGHTCRAWLER"
strings /evidence/aegis_memory.lime | grep "IMPLANT"
```

> **FLAG 6:** What is the full operation identifier string embedded in the malware config?

---

## Part 7 — Filesystem Correlation

Memory forensics and disk forensics complement each other. The malware referenced
specific file paths in its configuration — verify if those artifacts exist on disk.

```bash
# Check for rootkit staging directory
ls -la /tmp/.kernel_mod/

# Check for persistence service
cat /etc/systemd/system/systemd-updaterd.service

# What service name does the malware use for persistence?
strings /evidence/aegis_memory.lime | grep "systemd-updaterd"
```

> **FLAG 7:** What is the name of the persistence service installed by the malware?
> What path does the rootkit module live at?

---

## Submission Requirements

1. **Flags 1–7** with exact values
2. **Volatility 3 command log** — all plugin commands run and their key output lines
3. **String extraction commands** — document every `strings | grep` that yielded results
4. **Malware Profile Summary** — a structured table:
   ```
   Component         | Value
   ─────────────────────────────────────
   Process path      | ...
   C2 server         | ...
   Operation name    | ...
   DB credential     | ...
   Persistence svc   | ...
   Rootkit path      | ...
   ```
5. **Narrative** — one paragraph explaining what the malware was designed to do,
   based solely on what you found in memory

**Oral Defense:** Be ready to explain:
- Why does deleting a malicious binary not prevent memory forensics from finding it?
- What is the LiME format and why is it better than `/dev/mem` for memory acquisition?
- What is the difference between `linux.pslist` and `linux.pstree` — when do you use each?
- How can a credential live in RAM but never touch disk?

---

## Tool Quick Reference

```bash
# Integrity verification
sha256sum /evidence/aegis_memory.lime

# String extraction
strings /evidence/aegis_memory.lime | grep "pattern"
strings -n 8 /evidence/aegis_memory.lime | grep "pattern"  # min 8-char strings

# Hex analysis of specific sections
xxd /evidence/aegis_memory.lime | grep -A 2 "pattern"

# Volatility 3 plugins
vol3 -f <dump> banners.Banners               # identify kernel
vol3 -f <dump> linux.pslist.PsList           # process list
vol3 -f <dump> linux.pstree.PsTree           # process tree
vol3 -f <dump> linux.cmdline.CmdLine         # process command lines
vol3 -f <dump> linux.netstat.Netstat         # network connections
vol3 -f <dump> linux.bash.Bash               # bash history from memory
vol3 -f <dump> linux.envars.Envars           # environment variables per process

# File size / timing
ls -lh /evidence/aegis_memory.lime
file /evidence/aegis_memory.lime
```

---

## Understanding LiME Format

LiME (Linux Memory Extractor) adds a header before each memory segment:

```
typedef struct {
    uint32_t magic;       // 0x4C694D45 = "LiME"
    uint32_t version;     // format version
    uint64_t s_addr;      // start physical address
    uint64_t e_addr;      // end physical address
    uint8_t  reserved[8];
} lime_header_t;
```

This is why `file /evidence/aegis_memory.lime` shows the LiME magic signature.
Volatility 3 understands LiME natively — no conversion needed.
