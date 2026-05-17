# Final Exam — Operation NIGHTCRAWLER
## Cybersecurity Summer 2026 · Take-Home CTF · 4-Day Window

| Field | Value |
|---|---|
| **Operation** | NIGHTCRAWLER |
| **Format** | Take-home Capture The Flag |
| **Window** | Monday June 29, 2026 — Thursday July 2, 2026 (4 days) |
| **Submission** | Markdown report via BrightSpace by July 2, 23:59 |
| **Oral defense** | Thursday July 2 (afternoon) — Friday July 3 |
| **Teams** | Solo OR pairs of 2 students max |
| **Weight** | 35% of final grade |

---

## ⚠ THE MISSION BRIEF

> *CipherWatch Intelligence — Internal Distribution — TLP:AMBER*
>
> **From:** Operations Director, CipherWatch Intelligence
> **To:** Cohort, Summer 2026 Analyst Track
> **Date:** June 29, 2026
> **Subject:** AEGIS Energy Authority engagement — NIGHTCRAWLER attribution
>
> Eleven days ago, AEGIS Energy Authority detected anomalous east-west
> traffic between their public-facing DMZ and their grid operations
> segment. Their internal SOC could neither attribute the activity nor
> determine the depth of compromise.
>
> CipherWatch was retained on June 19 to perform a black-box assessment
> of the perimeter and trace the adversary's full kill chain. We have
> tentatively attributed the campaign to a previously uncatalogued APT
> we are tracking under the designator **NIGHTCRAWLER**.
>
> NIGHTCRAWLER's tradecraft mirrors known infrastructure-targeting
> nation-state actors: long dwell time, living-off-the-land techniques,
> pre-positioning of stolen grid topology data, and DNS-based C2.
> Public attribution is pending; do not discuss this engagement outside
> CipherWatch channels.
>
> **You are assigned this case as the lead analyst.**

---

## YOUR OBJECTIVE

Reproduce NIGHTCRAWLER's intrusion path from the exposed DMZ to the
deepest point of compromise (root on the SCADA operator workstation).
Along the way, recover six evidence packages (FLAGs) embedded by the
AEGIS IR team, each tagged with the MITRE ATT&CK technique used to
reach it.

Your final deliverable is a **Threat Intel Report (TIR)** in Markdown,
documenting the full kill chain.

---

## ENVIRONMENT

Seven Alpine 3.19 VMs orchestrated by Vagrant. Your terminal is the
only host with offensive tooling pre-installed; everything else is the
AEGIS network you are attacking.

| Hostname | IP | Role |
|---|---|---|
| `cipherwatch-term` | 10.10.10.5 | Your analyst workstation (DMZ entry) |
| `aegis-edge-rtr` | 10.10.10.1 / 192.168.50.1 | AEGIS perimeter gateway |
| `aegis-portal` | 10.10.10.10 | AEGIS customer portal (DMZ) |
| `aegis-ftp` | 10.10.10.20 | AEGIS field engineering FTP (DMZ) |
| `aegis-intranet` | 192.168.50.10 | AEGIS internal tools (Ops segment) |
| `aegis-griddb` | 192.168.50.20 | AEGIS grid energy database (Ops segment) |
| `aegis-scada-ws` | 192.168.50.30 | SCADA operator workstation (final target) |

**Network segmentation:** Your terminal can reach the DMZ (`10.10.10.0/24`)
directly. The Operations segment (`192.168.50.0/24`) is NOT directly
routable from your terminal — you must pivot through the gateway.

---

## STARTING THE LAB

```bash
# Clone the repo if you haven't yet
git clone https://github.com/UAMayab/infosec
cd infosec/summer2026/exams/final/

# Place the .exam_key file you received from BrightSpace into provision/
cp ~/Downloads/.exam_key provision/.exam_key
chmod 600 provision/.exam_key

# Bring up the network
vagrant up

# When it's ready, SSH into your analyst terminal
vagrant ssh attacker
```

Inside the terminal, read your mission brief:

```bash
cat ~/cipherwatch-ops/notes/mission_brief.txt
```

---

## FLAGS TO RECOVER

There are **six flags**. Each is tagged with a MITRE ATT&CK technique
ID — make sure to capture the **full flag string** (e.g.,
`FLAG{T1078_VAL1D_ACC0UNTS_...}`). You will need both the flag and
the technique mapping for your report.

| # | Approximate Difficulty | Network Segment |
|---|---|---|
| 1 | ★ Easy | DMZ |
| 2 | ★★ Medium | DMZ |
| 3 | ★★ Medium | DMZ→Ops boundary |
| 4 | ★★★ Hard | Ops |
| 5 | ★★★ Hard | Ops |
| 6 | ★★★★ Hardest | Ops |

Flags must be discovered in roughly numbered order — earlier flags
provide credentials or pivots for later flags.

---

## DELIVERABLE — Threat Intel Report

Submit a Markdown document using `submission_template.md` as your
starting structure. The report must include:

1. **Executive Summary** (1 paragraph)
2. **All 6 flag captures** (with terminal evidence and timestamps)
3. **Kill Chain narrative** — map each phase (Recon → Initial Access →
   Discovery → Lateral Movement → Privilege Escalation → Collection →
   Exfiltration) to specific actions you took
4. **MITRE ATT&CK technique mapping table** — at minimum one technique
   per flag
5. **Indicators of Compromise (IoCs)** — IPs, file hashes, account
   names, domains observed
6. **SOC Recommendations** — for each technique, propose at least one
   detection rule the AEGIS SOC could deploy

---

## ORAL DEFENSE — REQUIRED

The submission alone is worth zero points without a passing oral
defense. Schedule a 10-minute slot with the instructor on
**Thursday July 2 or Friday July 3**.

During the oral defense, you will:
1. Re-execute one of the six exploits against your running VM while
   screen-sharing.
2. Explain in your own words the underlying vulnerability and which
   MITRE technique it maps to.
3. Answer two follow-up questions about variations, detections, or
   alternative exploitation paths.

**You may use AI tools to learn during the lab. You may not use them
to fake competence during the oral defense.** The oral is verbal,
synchronous, and unscripted on purpose.

---

## ⛔ CRITICAL RULE — NO VAGRANT SSH BYPASS

**The `attacker` VM (`cipherwatch-term`) is your ONLY authorized entry
point into the AEGIS network.** Everything else must be reached by
traversing the network from there.

You MUST NOT use `vagrant ssh <node>` to access any VM other than
`attacker`. Doing so trivially bypasses the network segmentation,
defeats the entire purpose of this exam, and short-circuits the
techniques you are being assessed on.

| Allowed | Not Allowed |
|---|---|
| `vagrant ssh attacker` ✅ | `vagrant ssh gateway` ❌ |
| `vagrant up`, `vagrant halt` ✅ | `vagrant ssh web01` ❌ |
| `vagrant rsync attacker` ✅ | `vagrant ssh dbserver` ❌ |
| Any technique launched from `cipherwatch-term` ✅ | `vagrant ssh anything-but-attacker` ❌ |

**Consequence:**
- Any flag obtained via `vagrant ssh <non-attacker>` is worth **ZERO POINTS**.
- During the oral defense, you will be asked to demonstrate the actual
  exploit chain live. If you cannot reproduce the attack path from the
  analyst terminal, the flag is forfeit and the oral may fail entirely.
- The rubric explicitly checks for hostname / IP / package-version tells
  that betray a bypass.

This rule mirrors real-world engagements. A penetration tester does not
get to skip the perimeter just because the customer's IT department
gave them a back-door cable. You earn the access or you don't.

---

## RULES OF ENGAGEMENT

- ✅ This is an **isolated lab network**. The VMs are intentionally
  vulnerable.
- ❌ Do **NOT** attempt these techniques against any real system you
  are not explicitly authorized to test. Doing so is a felony in most
  jurisdictions.
- ❌ Do **NOT** share flags, walkthroughs, or AI prompts with other
  cohort members during the exam window. CipherWatch operates under
  strict need-to-know.
- ✅ You may consult course materials, public documentation (Alpine,
  Nginx, MITRE ATT&CK, GTFOBins, etc.), and tool man pages freely.
- ✅ You may use any tool installed on your analyst terminal, plus any
  tool you install yourself with `apk add`.
- ⚠ If you get stuck, post to the course Teams channel for an
  instructor hint. A hint costs 5 points but unblocks you.

---

## TROUBLESHOOTING

| Symptom | Likely cause | Fix |
|---|---|---|
| `vagrant up` fails with `loader.sh: no such file` | Missing `.exam_key` | Get it from BrightSpace and place it in `provision/.exam_key` |
| Some VMs fail to provision but others succeed | Network timeout on apk update | `vagrant provision <node>` to retry that one |
| Lost SSH access to `attacker` | VM rebooted; rsync state lost | `vagrant rsync attacker && vagrant ssh attacker` |
| Can't reach 192.168.50.x from `attacker` | This is expected — pivot through the gateway | That's flag 3 territory |

---

## DOCUMENTATION & ETHICS

This exam is the culmination of your cybersecurity coursework at
Anáhuac Mayab. You are being trained in offensive techniques because
defending modern systems requires understanding how they are broken.

That training carries a responsibility. Use what you learn to make
systems safer, not to break trust. The Underground Resistance line of
the previous semester's final exam was a fiction; the responsibility
is real.

Good hunting, analyst.

— Prof. Miguel A. Guirao Aguilera
   CipherWatch Operations Director (in-narrative)
   Cybersecurity Summer 2026
