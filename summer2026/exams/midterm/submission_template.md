# Operation IRON CURTAIN — Threat Detection Report
## Summer 2026 Midterm — Snort IDS

| Field | Value |
|---|---|
| **Student 1** | [Full Name] — [Student ID] |
| **Student 2** | [Full Name] — [Student ID] |
| **Date** | [Submission Date] |
| **Course** | Cybersecurity — Summer 2026 — Universidad Anáhuac Mayab |

---

## Part 1: Installation & Verification

### 1.1 Network Topology

**IP Addresses Discovered:**

| VM | Interface | IP Address | Role |
|---|---|---|---|
| aegis-ids | | | Management (NAT) |
| aegis-ids | | | Recon segment |
| aegis-ids | | | Field segment |
| recon-node | | | |
| aegis-field-portal | | | |

**Network Topology Diagram:**

```
[paste your ASCII diagram here]
```

**Connectivity test (recon-node → field-portal):**

```
[paste ping output here]
```

---

### 1.2 Snort Version & Test Run

**`snort --version`:**

```
[paste output here]
```

**`snort -T -c /etc/snort/snort.conf`:**

```
[paste output here]
```

---

### 1.3 Monitoring Interface

**Selected interface:** `[interface name]`

**Why this interface:**

[Your explanation]

**`ip link show`:**

```
[paste output here]
```

**`tcpdump` sample confirming traffic visibility:**

```
[paste tcpdump output here]
```

---

## Part 2: Snort Rule Syntax & Custom Rules

### Rule 1

**Complete rule:**

```snort
[paste your rule here]
```

**What it detects:**

[Explain what network event this rule matches]

**Why this event matters:**

[Explain the security significance — what would an attacker doing this imply?]

**Evidence the rule fires (from Part 4):**

```
[paste Snort alert entry here — fill this in after completing Part 4]
```

---

### Rule 2

**Complete rule:**

```snort
[paste your rule here]
```

**What it detects:**

[Explain what network event this rule matches]

**Why this event matters:**

[Explain the security significance]

**Evidence the rule fires (from Part 4):**

```
[paste Snort alert entry here]
```

---

## Part 3: Configuration & Community Rules

### 3.1 snort.conf Configuration

**Relevant snort.conf excerpt:**

```
[paste the four configured lines: HOME_NET, RULE_PATH, output alert_full, include directives]
```

---

### 3.2 Community Rules Download

**Commands run:**

```bash
[paste commands here]
```

**`ls /etc/snort/rules/` after installation:**

```
[paste output here]
```

---

### 3.3 Full Configuration Validation

**`snort -T -c /etc/snort/snort.conf` (final, with all rules):**

```
[paste full output — rule count and "successfully validated" line]
```

---

## Part 4: Detection Demonstration

> Snort was running with this command during all attacks:
```bash
sudo snort -i [interface] -c /etc/snort/snort.conf -A full -l /var/log/snort/
```

---

### 4.1 Attack 1 — nmap Reconnaissance

**Commands run (from recon-node):**

```bash
[paste exact nmap commands with target IP]
```

**Snort alert output:**

```
[paste relevant alert entries from /var/log/snort/snort.alert]
```

**Analysis — which scans were detected and which were not:**

[Your analysis]

---

### 4.2 Attack 2 — hping3 Flood

**Commands run:**

```bash
[paste hping3 commands with target IP]
```

**Snort alert output:**

```
[paste relevant alert entries]
```

**Analysis:**

[Your analysis]

---

### 4.3 Attack 3 — Nikto Web Scanner

**Command run:**

```bash
nikto -h [field_portal_ip] -p 80
```

**Nikto output summary:**

```
[paste nikto findings]
```

**Snort alert output:**

```
[paste alert entries — look for both community rule hits AND your custom Rule 2]
```

**Did custom Rule 2 fire? Evidence:**

```
[paste specific alert entry for Rule 2]
```

---

### 4.4 FTP Interaction

**FTP terminal session (from recon-node):**

```
[paste ftp session output including login with anonymous user]
```

**Snort alert output:**

```
[paste FTP-related alert entries — look for your custom Rule 1]
```

**Did custom Rule 1 fire? Evidence:**

```
[paste specific alert entry for Rule 1]
```

---

### 4.5 Full Alert Log Excerpt

```
[paste minimum 30 alert entries from /var/log/snort/snort.alert]
```

---

## Part 5: Analysis & Reflection

### Detection Coverage Table

| Attack | Detected? | Rule Source | Alert Message |
|---|---|---|---|
| nmap SYN scan | | Community / Custom / None | |
| nmap version scan | | | |
| nmap NULL scan | | | |
| hping3 SYN flood | | | |
| hping3 ICMP flood | | | |
| Nikto web scan | | | |
| FTP anonymous login | | | |

---

### Blind Spots

[What attacks did Snort miss, and why? What rules would catch them?]

---

### IDS vs. IPS

[Operational difference in your own words. Deployment scenarios.]

---

### SOC Recommendations Memo

**TO:** AEGIS Energy Authority — SOC Team
**FROM:** [Team Names], CipherWatch Intelligence
**RE:** Threat Detection Posture — Recommendations

-
-
-
-
-

---

## Part 6: Lab Feedback (+5 bonus pts)

Awarded for honest completion. Negative feedback earns full credit.

### 6.1 Did anything in the lab not work as expected?

[Bugs, broken commands, packages that wouldn't install, VMs that wouldn't provision, instructions that were unclear, network behavior that was confusing. Be specific — paste the error you saw.]

### 6.2 What was the hardest part — and was it the *intended* difficulty?

### 6.3 What was the most useful tool or concept you learned?

### 6.4 If you could change ONE thing about this exam, what would it be?

### 6.5 How many hours did you actually spend on this exam?

---

## Attestation

- [ ] All Snort alerts above were captured by a real Snort instance running on the correct interface, not fabricated, edited, or copied from external sources.
- [ ] Custom rules were authored by us, not copied from community.rules or AI tools.
- [ ] We can re-run any attack and demonstrate the rule firing live during the oral defense.

**Signature:** [Type your name(s)]
**Date:** [YYYY-MM-DD]

---

*Submission word count (Part 5): approximately [N] words*
