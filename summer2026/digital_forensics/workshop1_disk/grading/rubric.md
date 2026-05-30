# DEAD RECKONING I — Grading Rubric

**Total Points: 100 + 10 bonus**

---

## Flags (50 points)

| Flag | Answer | Points |
|---|---|---|
| FLAG 1 | SHA-256 of vitalis_server.img (varies per provision run — compare to `/evidence/chain_of_custody.txt`) | 10 |
| FLAG 2 | `40 deg 45' 32.04" N, 73 deg 59' 6.36" W` (or equivalent decimal: `40.7589 N, 73.9851 W`) | 10 |
| FLAG 3 | `Vu1n3r@b1l3#2026!` | 10 |
| FLAG 4 | `10.13.37.201` | 10 |
| FLAG 5 | 1 PNG carved; total recovered files: 1 (accept ±1 for foremost version differences) | 10 |

---

## Methodology Documentation (30 points)

| Criterion | Points |
|---|---|
| Command log is complete and in chronological order | 10 |
| Correct use of `fls -d` to identify deleted inodes before running `icat` | 10 |
| Foremost run with `-v` flag and output directory correctly reviewed | 10 |

---

## Written Narrative (20 points)

| Criterion | Points |
|---|---|
| Part 1: Chain of custody reasoning explained (not just the hash) | 5 |
| Part 2: Filesystem structure described (label, allocated vs deleted files) | 5 |
| Part 3–4: Evidence files interpreted in context (not just listing values) | 5 |
| Part 5: Distinction between inode recovery and carving explained correctly | 5 |

---

## Oral Defense (pass/fail gate)

Student must correctly answer **3 of 4** questions during oral defense. Inability to explain
any command they ran in the command log = automatic partial credit reduction.

Questions:
1. Why do we hash evidence before and after acquisition?
2. Why does `rm` not always erase file contents on ext4?
3. What is the difference between `icat` recovery and `foremost` carving?
4. What do mtime, atime, and ctime represent? Which changes on deletion?

---

## Bonus (10 points)

- +5: Student used `istat` to build a partial timeline from inode timestamps
- +5: Student identified the filesystem label and block size from `fsstat` output
  and correctly explained what those values mean

---

## Common Mistakes to Watch For

- Running `foremost` before `sha256sum` (breaks chain of custody order)
- Using the wrong inode number (verify with `istat` before extracting)
- Reporting GPS in decimal degrees without checking N/S/E/W direction
- Not redirecting `icat` output to a file (displaying binary on terminal)
