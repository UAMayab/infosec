# DEAD RECKONING III — Instructor Solution

> **INSTRUCTOR ONLY — Do not distribute to students**

---

## Pre-Lab Verification

After `vagrant up`, confirm the malware process is captured in the dump:

```bash
# From inside the VM
strings /evidence/aegis_memory.lime | grep "NIGHTCRAWLER_IMPLANT"
# Expected: NIGHTCRAWLER_IMPLANT_v2.3

strings /evidence/aegis_memory.lime | grep "172.16.200"
# Expected: 172.16.200.47

cat /evidence/.provision_meta  # shows malware PID from provision time
```

If none of these return results, the memory capture happened before the malware process
loaded. Re-provision: `vagrant destroy -f && vagrant up`

---

## Flag 1 — Integrity Verification

```bash
sha256sum /evidence/aegis_memory.lime
cat /evidence/chain_of_custody.txt | grep "Hash Value"
```

**Answer:** Hash matches — "Yes"

The hashes are set during provision so they will always match on a fresh `vagrant up`.

---

## Flag 2 — Kernel Version

```bash
vol3 -f /evidence/aegis_memory.lime banners.Banners
```

Expected output:
```
Volatility 3 Framework ...
Progress:  ...
Offset  Banner
0x...   Linux version 5.15.x-xx-generic (buildd@...) #... SMP ... UTC
```

Or via strings:
```bash
strings /evidence/aegis_memory.lime | grep "Linux version" | head -3
```

**Answer:** Depends on Ubuntu 22.04 kernel at provision time (e.g., `5.15.0-127-generic`).
Get canonical value with `uname -r` from a running VM.

---

## Flag 3 — Malicious Process Command Line

### Method A: Volatility 3 (preferred)

```bash
vol3 -f /evidence/aegis_memory.lime linux.cmdline.CmdLine
```

Look for a Python process running from `/opt/`:
```
PID    PPID   Name         Cmdline
...    ...    python3      /opt/.nightcrawler_agent
```

### Method B: strings + grep (always works)

```bash
strings /evidence/aegis_memory.lime | grep "nightcrawler"
strings /evidence/aegis_memory.lime | grep "/opt/\."
```

**Answer:** `/opt/.nightcrawler_agent`

---

## Flag 4 — Database Credential in Memory

```bash
strings /evidence/aegis_memory.lime | grep "AEGIS_DB_PASS"
```

Expected output:
```
AEGIS_DB_PASS      = "4p7_m4573r_2026!"
```

Or broader search:
```bash
strings /evidence/aegis_memory.lime | grep "4p7_"
```

**Answer:** `4p7_m4573r_2026!`

---

## Flag 5 — C2 Address

```bash
# Volatility 3 network connections
vol3 -f /evidence/aegis_memory.lime linux.netstat.Netstat

# Strings approach (always works)
strings /evidence/aegis_memory.lime | grep "172.16.200"
```

Expected string in dump:
```
C2_HOST            = "172.16.200.47"
C2_PORT            = "8080"
```

Also appears as:
```
"c2":         "172.16.200.47:8080"
```

**Answer:** `172.16.200.47:8080`

---

## Flag 6 — Operation Identifier

```bash
strings /evidence/aegis_memory.lime | grep "NIGHTCRAWLER_IMPLANT"
```

Expected:
```
OPERATION_ID       = "NIGHTCRAWLER_IMPLANT_v2.3"
```

**Answer:** `NIGHTCRAWLER_IMPLANT_v2.3`

---

## Flag 7 — Persistence & Rootkit

```bash
# Service name from memory
strings /evidence/aegis_memory.lime | grep "systemd-updaterd"

# Rootkit path from memory
strings /evidence/aegis_memory.lime | grep "rootkit.ko"

# Filesystem verification
ls -la /tmp/.kernel_mod/
cat /etc/systemd/system/systemd-updaterd.service
```

**Answer:**
- Persistence service: `systemd-updaterd`
- Rootkit path: `/tmp/.kernel_mod/rootkit.ko`

---

## Complete Malware Profile

```
Component         | Value
─────────────────────────────────────────────────────────
Process path      | /opt/.nightcrawler_agent
Process name      | python3 (masquerade)
C2 server         | 172.16.200.47:8080
Operation name    | NIGHTCRAWLER_IMPLANT_v2.3
DB credential     | AEGIS_DB_PASS=4p7_m4573r_2026!
DB user           | aegis_admin
App secret        | jwt_s3cr3t_k3y_2026!
Persistence svc   | systemd-updaterd
Persistence path  | /etc/systemd/system/systemd-updaterd.service
Rootkit path      | /tmp/.kernel_mod/rootkit.ko
Exfil key         | AES256:cipherwatch:nightcrawler:2026
Exfil endpoint    | http://172.16.200.47:8080/collect
```

---

## Sample Student Narrative (Expected Quality)

> "The malware is a Python implant at `/opt/.nightcrawler_agent`, deliberately hidden
> using a leading dot in its filename. It was running as a persistent background process
> using a fake systemd service named `systemd-updaterd` — chosen to blend in with
> legitimate systemd service names. The implant holds its entire C2 configuration
> in-memory as Python variables, including the C2 address (172.16.200.47:8080) and
> stolen database credentials (AEGIS_DB_PASS). It was designed to stage a rootkit
> from the C2 server to /tmp/.kernel_mod/. The presence of an AES256 exfil key suggests
> data was encrypted before transmission. The operation identifier NIGHTCRAWLER_IMPLANT_v2.3
> matches the APT campaign name from the NIGHTCRAWLER final exam scenario, confirming
> this is the same threat actor."

---

## Instructor Notes

### Volatility 3 Symbol Downloads

On first run, Volatility 3 will attempt to download Linux symbol tables from:
`https://downloads.volatilityfoundation.org/volatility3/symbols/linux/`

This requires internet access from inside the VM. If unavailable, all flags are still
reachable via `strings | grep` — alert students of the fallback path if needed.

### AVML Capture Timing

The provision script sleeps 5 seconds after launching the malware before running avml.
This is sufficient for Python to initialize and populate variables. If you see flags
missing from the dump, increase the sleep and re-provision.

### What Volatility 3 Needs for Full Plugin Support

- `linux.pslist`: requires Linux symbol ISF file for the exact kernel
- `banners.Banners`: no symbols needed
- `linux.cmdline`: requires symbols
- `linux.netstat`: requires symbols

The kernel symbols can be auto-downloaded if the Ubuntu 22.04 kernel matches a known
build in the Volatility Foundation's symbol repository. This works for common LTS kernels.

### Cross-Workshop Connection

Students who did Workshop 2 (DEAD RECKONING II) will recognize:
- `NIGHTCRAWLER` operation name from the NIGHTCRAWLER final exam
- `/tmp/.sysupd` from Workshop 2 bash_history (the dropper that installed this implant)
- `aegis_admin` database username from Workshop 2 connection logs

Award bonus points if students articulate these connections in their narrative.
