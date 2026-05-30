# DEAD RECKONING III — Grading Rubric

**Total Points: 100 + 15 bonus**

---

## Flags (70 points)

| Flag | Answer | Points |
|---|---|---|
| FLAG 1 | SHA-256 matches chain_of_custody.txt — "Yes" | 5 |
| FLAG 2 | Linux kernel version (varies — check `uname -r` in VM; Ubuntu 22.04 typically `5.15.x-generic`) | 10 |
| FLAG 3 | `/opt/.nightcrawler_agent` (full path) | 15 |
| FLAG 4 | `4p7_m4573r_2026!` | 15 |
| FLAG 5 | `172.16.200.47:8080` | 10 |
| FLAG 6 | `NIGHTCRAWLER_IMPLANT_v2.3` | 5 |
| FLAG 7 | Service: `systemd-updaterd` / Rootkit: `/tmp/.kernel_mod/rootkit.ko` | 10 |

---

## Command Documentation (20 points)

| Criterion | Points |
|---|---|
| Volatility 3 plugin commands documented with output snippets | 10 |
| String extraction commands documented (grep patterns shown) | 10 |

---

## Malware Profile & Narrative (10 points)

| Criterion | Points |
|---|---|
| Malware Profile table completed with all fields | 5 |
| Narrative correctly describes malware purpose using memory evidence | 5 |

---

## Oral Defense (pass/fail gate)

Must answer 3 of 4 correctly:

1. **"Why does deleting a malicious binary not prevent memory forensics from finding it?"**
   Expected: The running process is already loaded into RAM. Deleting the binary removes
   the disk copy but the process continues running with all its data in memory. A memory
   dump captures that state.

2. **"What is the LiME format and why is it preferred over /dev/mem?"**
   Expected: LiME uses a loadable kernel module (or avml in userspace) to access physical
   memory in a consistent, structured way. `/dev/mem` has been restricted in modern kernels
   (CONFIG_STRICT_DEVMEM) and doesn't provide complete access. LiME also adds segment
   headers so Volatility can reconstruct physical address ranges.

3. **"What is the difference between linux.pslist and linux.pstree?"**
   Expected: `pslist` lists all processes as a flat table (PID, PPID, name, etc.).
   `pstree` shows the parent-child hierarchy, which reveals whether a suspicious process
   was spawned by init, bash, another process, etc. `pstree` is better for spotting
   unusual process parentage.

4. **"How can a credential live in RAM but never touch disk?"**
   Expected: Processes can receive credentials as environment variables, function arguments,
   or via stdin — all of which live in process memory but may never be written to any file.
   Malware often deliberately avoids disk writes to evade file-based detection.

---

## Bonus (15 points)

- +5: Student used `linux.envars.Envars` plugin and identified the malware's
  environment variables vs embedded strings (shows understanding of env vs code-level config)
- +5: Student used `linux.bash.Bash` plugin and correlated with Workshop 2 bash_history findings
- +5: Student notes the `systemd-updaterd.service` file on disk and explains why this
  combined memory+disk evidence is stronger than either alone

---

## Grading Notes

- FLAG 2 (kernel version) is system-dependent. Get the canonical value by running
  `uname -r` inside the provisioned VM. Accept any kernel version that matches this.
- FLAG 3: Accept `/opt/.nightcrawler_agent` OR the full Python cmdline
  (`python3 /opt/.nightcrawler_agent`). Both are correct depending on whether they
  found it via `linux.pslist` (shows process name `python3`) or `linux.cmdline`
  (shows full command).
- Volatility 3 may auto-download Linux symbol tables on first run — this requires
  internet access from inside the VM. If the VM doesn't have internet, students
  can still find all flags using `strings` + `grep` (Part 2 is the exception — no
  Volatility needed for string-based flags).

---

## Symbol Table Download Note (Instructor)

If Volatility 3 can't download symbols automatically:
```bash
# Inside the VM, manually verify kernel version
uname -r

# Volatility 3 will look for symbols at:
# ~/.cache/volatility3/
# Accept strings-based answers for any flag if Volatility plugins fail
```

The `banners.Banners` plugin works without symbol tables and always gives FLAG 2.
The `linux.cmdline.CmdLine` plugin requires symbols for FLAG 3 — but `strings | grep`
on `/proc/[malware_pid]/cmdline` pattern works as fallback.
