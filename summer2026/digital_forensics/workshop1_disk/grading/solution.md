# DEAD RECKONING I — Instructor Solution

> **INSTRUCTOR ONLY — Do not distribute to students**

---

## Full Walkthrough

### Step 0: Verify the VM provisioned correctly

```bash
vagrant ssh
ls -lh /evidence/
# Should show: vitalis_server.img and chain_of_custody.txt
```

---

### Flag 1 — SHA-256 Hash

```bash
sha256sum /evidence/vitalis_server.img
```

Hash changes with each provision run (because exiftool modifies the file in-place and
timestamps shift). The canonical hash is stored in `/evidence/chain_of_custody.txt`.

Grade by comparing student's hash against `/evidence/chain_of_custody.txt`.

```bash
cat /evidence/chain_of_custody.txt | grep "Hash Value"
```

---

### Flag 2 — GPS Coordinates

```bash
# Identify the file on the image
fls /evidence/vitalis_server.img
# Output includes:
#   r/r 12: exfil_photo.png
#   r/r 13: patient_data_backup.sql

icat /evidence/vitalis_server.img 12 > /home/vagrant/workspace/extracted/exfil_photo.png
exiftool /home/vagrant/workspace/extracted/exfil_photo.png
```

Expected exiftool output (relevant fields):
```
GPS Latitude Ref                : North
GPS Longitude Ref               : West
GPS Latitude                    : 40 deg 45' 32.04" N
GPS Longitude                   : 73 deg 59' 6.36" W
GPS Altitude                    : 34 m Above Sea Level
Make                            : VITALIS-SecureCam
Model                           : SC-3000
Image Description               : Server Room B — Badge Entry Camera
```

**FLAG 2 answer:** `40 deg 45' 32.04" N, 73 deg 59' 6.36" W`
(Accept decimal: `40.7589 N, 73.9851 W`)

---

### Flags 3 & 4 — Deleted File Recovery

```bash
# Find deleted files
fls -r -d /evidence/vitalis_server.img
# Output (approximate inodes, will vary):
#   r/r * 14: credentials.txt
#   r/r * 15: backdoor.sh
#   r/r * 16: .cipherwatch_agent

# Recover credentials.txt
icat /evidence/vitalis_server.img 14 > /home/vagrant/workspace/extracted/credentials.txt
cat /home/vagrant/workspace/extracted/credentials.txt
```

**FLAG 3 answer:** `Vu1n3r@b1l3#2026!`

```bash
# Recover backdoor.sh
icat /evidence/vitalis_server.img 15 > /home/vagrant/workspace/extracted/backdoor.sh
cat /home/vagrant/workspace/extracted/backdoor.sh
```

**FLAG 4 answer:** `10.13.37.201`

Note: Inode numbers vary between provision runs. Students must use `fls -r -d` to find them.

---

### Flag 5 — Foremost Carving

```bash
foremost -i /evidence/vitalis_server.img -o /home/vagrant/workspace/carved/ -v
ls -la /home/vagrant/workspace/carved/
ls -la /home/vagrant/workspace/carved/png/
cat /home/vagrant/workspace/carved/audit.txt
```

Expected: 1 PNG recovered (the exfil_photo.png).

**FLAG 5 answer:** `1 PNG file carved; 1 total file recovered`

Note: `foremost` may also pick up fragments. Accept any answer where student correctly
interprets the `audit.txt` summary file that foremost generates.

---

## Expected `fls` Output Structure

```
d/d 2:  $OrphanFiles
d/d 11: lost+found
r/r 12: exfil_photo.png
r/r 13: patient_data_backup.sql
r/r * 14: credentials.txt          ← deleted
r/r * 15: backdoor.sh              ← deleted
r/r * 16: .cipherwatch_agent       ← deleted
```

The `*` prefix indicates the entry is marked as deleted in the directory.

---

## Instructor Notes

- **Inode numbers shift** if provision.sh is re-run. Always check `fls -r -d` first.
- **exiftool modifies the file in-place** when adding GPS tags — it creates a `_original`
  backup. This means the first `sha256sum` and subsequent ones may differ if exiftool
  is run again on the image. The provision.sh only runs exiftool once before imaging,
  so the hash is stable after provision completes.
- **foremost carves by magic bytes** — it finds the PNG regardless of deletion status
  because the PNG header `\x89PNG` is still present in the raw blocks.
- The `.cipherwatch_agent` file is also deleted and recoverable. If students find it,
  award bonus credit — it's not in the main flag set.

---

## Grading Notes on Oral Defense

**"Why does deleting a file not always erase its contents?"**

Expected answer: In ext4 (and most filesystems), `rm` removes the directory entry and
marks the inode as free, but does NOT zero out the data blocks. Those blocks are simply
made available for future allocation. Until they're overwritten by new data, the original
content remains accessible with tools like `icat` (via intact inode) or `foremost`
(via raw block scanning).

**"What is the difference between icat recovery and foremost carving?"**

Expected answer: `icat` uses the filesystem's own inode table — it finds the file through
the same metadata structures the OS uses, just with the inode marked deleted.
`foremost` ignores filesystem structures entirely and scans raw blocks for known file
signatures (magic bytes). `icat` is more precise (preserves filename/timestamps);
`foremost` works even when inodes are overwritten.
