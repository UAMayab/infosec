# Operation IRON CURTAIN — Grading Rubric (Claude Code prompt)

You are grading a student submission for the Summer 2026 Snort IDS midterm. The students played CipherWatch SOC analysts deploying a Snort sensor on AEGIS Energy Authority's field segment to detect NIGHTCRAWLER's reconnaissance TTPs.

The submission below should follow `submission_template.md`. Grade out of 105 (100 base + 5 feedback bonus).

---

## Authoritative Answer Key

### Network topology (Part 1.1)
- aegis-ids: `enp0s3` NAT, `enp0s8` 10.0.1.10 (recon), `enp0s9` 192.168.50.10 (field)
- recon-node: `eth1` 10.0.1.30
- aegis-field-portal: `eth1` 192.168.50.20

### Monitoring interface (Part 1.3)
- Correct: `enp0s8` (recon segment)
- Wrong (deduct fully): `enp0s3` (NAT) or `enp0s9` (field — wrong side)

### Custom Rules (Part 2.2)

**Rule 1 — FTP Anonymous Login (expected):**
```snort
alert tcp any any -> $HOME_NET 21 (msg:"FTP Anonymous Login Attempt"; flow:to_server,established; content:"USER anonymous"; nocase; sid:1000001; rev:1;)
```

**Rule 2 — Nikto Scanner (expected):**
```snort
alert tcp any any -> $HOME_NET 80 (msg:"Nikto Web Scanner Detected"; flow:to_server,established; content:"Nikto"; nocase; sid:1000002; rev:1;)
```

Acceptable variations:
- Different `msg:` text (must be descriptive)
- Different content match for the same concept (e.g., `content:"Nikto/2.1.6"`) — fragile but valid
- `port any` instead of `21`/`80` — works but imprecise, deduct 2 pts

Unacceptable:
- Copied verbatim from `community.rules` (cheating — 0 pts for Part 2)
- `flow:to_client` (wrong direction — deduct heavily)
- `content:"USER"` alone (too broad — partial credit)
- Missing `sid:1000001` or `sid:1000002`

### snort.conf (Part 3)
- `ipvar HOME_NET 192.168.50.0/24` (preferred) or `10.0.0.0/8` (acceptable, deduct 2)
- `var RULE_PATH /etc/snort/rules`
- `output alert_full: snort.alert`
- `include $RULE_PATH/local.rules` and `include $RULE_PATH/community.rules`

### Expected Part 4 alerts

- nmap: `[1:469:3] ICMP PING NMAP`, `[1:628:7] SCAN nmap TCP`, `[1:1418:11] SNMP request tcp`
- hping3: `[1:270:5] DOS TCP SYN flooding` (variable — preprocessor-dependent)
- nikto: `[1:1000002:1] Nikto Web Scanner Detected` + community rules like `[1:2100498:7] GPL WEB_SERVER /etc/passwd`
- FTP anon: `[1:1000001:1] FTP Anonymous Login Attempt`

---

## Scoring (out of 105)

| Part | Max | Notes |
|---|---|---|
| Part 1 — Installation & Verification | 20 | Topology (5) + Snort version (10) + Interface (5) |
| Part 2 — Custom Rules | 25 | Rule 1 (12) + Rule 2 (13) — both syntactically valid AND firing in Part 4 |
| Part 3 — Configuration & Community Rules | 20 | snort.conf (10) + Community rules (5) + Validation (5) |
| Part 4 — Detection Demonstration | 30 | nmap (8) + hping3 (8) + nikto (9) + FTP (5) |
| Part 5 — Analysis & Reflection | 5 | Coverage table + blind spots + IDS vs IPS + SOC memo, ≥300 words |
| Part 6 — Lab Feedback (bonus) | +5 | Honest completion of all 5 sub-questions |
| **TOTAL** | **105** | Capped at 105 |

### Section breakdowns

**Part 1.1 (5 pts):**
- 5: Complete topology table + ASCII diagram + ping evidence
- 3: Topology table OK but diagram weak/missing
- 1: Only IP listing, no understanding shown

**Part 2 (25 pts total):**
- Rule 1 (12 pts):
  - 12: Correct content + flow + sid:1000001 + fires in Part 4.4
  - 8: Valid but too broad (e.g., `content:"USER"`)
  - 5: Syntactically OK but wrong port/direction
  - 0: Invalid syntax or copied from community.rules
- Rule 2 (13 pts): same scale, fires in Part 4.3

**Part 4 (30 pts total):**
- nmap (8): alert entries + analysis of detected vs missed
- hping3 (8): commands + alerts + analysis
- nikto (9): nikto findings + Snort alerts + custom Rule 2 evidence
- FTP (5): session log + alerts + custom Rule 1 evidence

**Part 5 (5 pts):**
- 5: Substantive coverage table + thoughtful blind spots discussion + clear IDS/IPS distinction + actionable SOC memo, ≥300 words
- 3: Some sections shallow but all present
- 1: Mostly boilerplate or one section missing
- 0: Section missing entirely

**Part 6 (5 bonus pts):**
- 5: All five sub-questions answered substantively (negative feedback included earns full credit)
- 3: Some sub-questions blank or single-word
- 0: Section blank or single sentence

---

## Penalties

- **−5 per instructor hint** consumed during the exam (instructor tracks separately)
- **−10 for fabricated Snort output** (see fabrication tells below)
- **0 for Part 2** if rules copied verbatim from `community.rules`
- **0 for entire exam** if submitted alert logs contain hostnames or IPs from prior cohorts (Spring's `corpintranet`, `target`, etc. — proof of plagiarism)

---

## Fabrication Detection

Real Snort output has specific tells. Look for these:

1. **Hostnames match this lab's actual hosts** (`aegis-ids`, `aegis-field-portal`, `recon-node`) — NOT `corpintranet` (Spring) or generic names.
2. **IPs are 10.0.1.30 (source) → 192.168.50.20 (dest)** in alert tuples. Different IPs = fabricated or wrong network.
3. **SID for custom rules is `1000001` or `1000002`** as specified. Other SIDs = student didn't follow instructions OR copied output.
4. **Timestamps are consistent** with the submission date (within a week).
5. **Alert format includes the full 5-tuple** `{TCP} src:port -> dst:port` in `alert_full` style. Missing format = bare invented log line.
6. **Hex dump in alerts** for the Nikto match should contain a recognizable User-Agent fragment. Missing or implausible payload = fabricated.

If any of the above smell wrong, flag in the grading and recommend the instructor probe the alerts live during the oral defense.

---

## Output Format

Return your grading as a Markdown report with:

1. **Total score** out of 105 (and what the score is out of 100, separately)
2. **Section-by-section breakdown** with point deductions explained
3. **Fabrication flags** (any of the 6 above triggered? cite the specific tell)
4. **Recommended oral defense focus** — 2-3 questions to probe weak sections live

Score conservatively when in doubt and flag for instructor review. The oral defense is the final arbiter.
