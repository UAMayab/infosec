# Operation DEAD RECKONING I — Disk & Filesystem Forensics

> **Classification:** CipherWatch Intelligence — DFIR Cell  
> **Case:** CW-2026-0529-VITALIS  
> **Difficulty:** Beginner  
> **Estimated Time:** 2–3 hours

---

## Mission Brief

Three days ago, the HOLLOW POINT assessment confirmed that VITALIS Healthcare's patient
portal was breached. The attacker exfiltrated patient records and installed a persistent
implant before being detected.

VITALIS IT pulled the web server offline and handed us a forensic disk image before
rebuilding the machine. Your job is to examine that image and answer the questions their
lawyers, their CISO, and eventually HIPAA auditors are going to ask.

You are not chasing the attacker. You are building the record of what they did.

---

## Learning Objectives

By the end of this workshop you will:

- Verify evidence integrity with cryptographic hashes (chain of custody)
- Navigate a disk image using the Sleuth Kit (`fsstat`, `fls`, `icat`)
- Recover deleted files and carve unallocated space with `foremost`
- Extract embedded metadata from files using `exiftool`
- Understand why forensic copies are made before any analysis begins

---

## Setup

```bash
# Clone / pull the repo on your host machine, then:
cd summer2026/digital_forensics/workshop1_disk/
vagrant up
vagrant ssh
```

Provision takes ~3 minutes. When complete, the evidence image is at:
`/evidence/vitalis_server.img`

---

## Background: The Sleuth Kit

The Sleuth Kit (TSK) is the gold standard open-source forensics toolkit. Key commands:

| Command | What it does |
|---|---|
| `fsstat` | Filesystem metadata and parameters |
| `fls` | List files and directories (including deleted) |
| `icat` | Extract file contents by inode number |
| `istat` | Inode metadata (timestamps, size, owner) |
| `blkls` | Extract raw data from unallocated blocks |

Deleted files in ext4 show up in `fls` with an asterisk `*` prefix. The inode still exists
and the file contents may still be on disk — until those blocks get overwritten.

---

## Part 1 — Chain of Custody

Before touching the evidence, **establish its integrity**.

```bash
sha256sum /evidence/vitalis_server.img
cat /evidence/chain_of_custody.txt
```

Compare the hash from `sha256sum` against the hash in `chain_of_custody.txt`.

> **FLAG 1:** Record the SHA-256 hash of `vitalis_server.img` in your submission.
> This is your baseline. If this hash ever changes, your analysis is compromised.

---

## Part 2 — Filesystem Reconnaissance

Examine the filesystem structure without modifying anything.

```bash
# Filesystem type, geometry, and timestamps
fsstat /evidence/vitalis_server.img

# List all files (recursive), including deleted entries
fls -r /evidence/vitalis_server.img

# List only deleted entries
fls -r -d /evidence/vitalis_server.img
```

Study the output. Notice the `d/d` (directory) and `r/r` (regular file) entries.
Deleted files are prefixed with `*`.

**Questions to answer as you explore:**
- What is the filesystem label?
- What files are present (not deleted)?
- How many files were deleted?

---

## Part 3 — Extract an Active File

One file on the disk contains embedded metadata that reveals sensitive location information.
Find it and extract it.

```bash
# List files with inodes
fls /evidence/vitalis_server.img

# Extract the file by inode number (replace XXXX with the actual inode)
icat /evidence/vitalis_server.img XXXX > /home/vagrant/workspace/extracted/exfil_photo.png

# Examine the metadata
exiftool /home/vagrant/workspace/extracted/exfil_photo.png
```

Look carefully at the EXIF output. Pay attention to GPS fields.

> **FLAG 2:** What are the GPS coordinates embedded in `exfil_photo.png`?
> Report them as: `[Latitude] [Direction], [Longitude] [Direction]`

---

## Part 4 — Recover Deleted Files

The attacker deleted files before leaving — a common anti-forensics move.
With `fls` you can still see deleted inodes. Use `icat` to recover them.

```bash
# Find deleted files
fls -r -d /evidence/vitalis_server.img

# For each deleted file inode, extract and examine
icat /evidence/vitalis_server.img DELETED_INODE_1 > /home/vagrant/workspace/extracted/recovered_1.txt
icat /evidence/vitalis_server.img DELETED_INODE_2 > /home/vagrant/workspace/extracted/recovered_2.sh
```

> **FLAG 3:** One deleted file contained administrative credentials.
> What is the `admin_password` value?

> **FLAG 4:** One deleted file contained a reverse shell command.
> What is the C2 (Command & Control) IP address the implant connects back to?

---

## Part 5 — File Carving with Foremost

`fls` + `icat` works when inode metadata is intact. For more aggressive recovery,
use `foremost` to carve files from raw disk data based on file signatures (magic bytes).

```bash
foremost -i /evidence/vitalis_server.img -o /home/vagrant/workspace/carved/ -v

# Review what was found
ls -la /home/vagrant/workspace/carved/
ls -la /home/vagrant/workspace/carved/png/
```

Foremost finds files by their header bytes (PNG: `\x89PNG`, JPEG: `\xFF\xD8\xFF`, etc.)
regardless of whether the filesystem metadata was deleted.

> **FLAG 5:** How many PNG files did `foremost` carve from the image?
> What is the total number of files recovered across all categories?

---

## Bonus — Inode Metadata Timeline

```bash
# See timestamps on a specific inode
istat /evidence/vitalis_server.img [inode]
```

The three timestamps on each inode are:
- **mtime** (modified): last file content change
- **atime** (accessed): last read
- **ctime** (changed): last metadata change (permissions, ownership, deletion)

Note how deletion changes `ctime` but the data blocks remain.

---

## Submission Requirements

Prepare a forensic report covering:

1. **Chain of Custody** — SHA-256 hash of the evidence image (Flag 1)
2. **GPS Coordinates** — From the surveillance photo (Flag 2)
3. **Recovered Credentials** — admin_password from the deleted file (Flag 3)
4. **C2 IP Address** — From the deleted backdoor script (Flag 4)
5. **Carving Results** — PNG count and total recovered files (Flag 5)
6. **Command Log** — Every command you ran, in order (use `history` or `script`)
7. **Narrative** — One paragraph per Part describing what you found and what it means

**Oral Defense:** Be ready to explain:
- Why do we hash evidence before analysis?
- Why does deleting a file not always erase its contents?
- What is the difference between `icat` recovery and foremost carving?
- What is the difference between mtime, atime, and ctime?

---

## Tool Quick Reference

```bash
sha256sum <file>                         # Hash for integrity verification
fsstat <image>                           # Filesystem statistics
fls -r <image>                           # List all files (recursive)
fls -r -d <image>                        # List only deleted files
icat <image> <inode> > output_file       # Extract file by inode
istat <image> <inode>                    # Inode metadata / timestamps
foremost -i <image> -o <output_dir> -v   # Carve files by signature
exiftool <file>                          # Extract/view metadata
file <file>                              # Identify file type by magic bytes
strings <file>                           # Extract printable strings
```
