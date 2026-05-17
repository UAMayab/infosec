# Grading Rubric — Lab 11: Operation OPEN AIR
## Wireless Security Assessment with aircrack-ng Suite — Summer 2026

**Total: 105 points (100 base + 5 lab feedback bonus) | Solo assignment**

You are grading a Markdown submission from a single student. The lab requires a real wardriving session, KML map generation, and a professional security assessment report. Anti-fabrication checks are critical — this is a field exercise and the data must be real.

---

## Part 1 — Setup & Verification (15 pts)

### 1.1 Monitor Mode Support (5 pts)

| Score | Criteria |
|---|---|
| 5 | Interface name documented; `iw list` or `airmon-ng` output confirms `* monitor`; card chipset identified |
| 3 | Monitor mode confirmed but no supporting command output |
| 1 | Interface identified but monitor mode support not verified |
| 0 | Missing or card does not support monitor mode with no explanation |

**Acceptable substitution:** If the student used an external USB adapter instead of internal card, award full points — this is a valid documented choice.

### 1.2 Tool Versions (5 pts)

| Score | Criteria |
|---|---|
| 5 | All five tool versions present: airmon-ng, airodump-ng, wash, gpsd, python3 |
| 3 | 3–4 tool versions present |
| 1 | 1–2 tool versions present |
| 0 | No tool verification |

### 1.3 GPS Fix (5 pts)

| Score | Criteria |
|---|---|
| 5 | `cgps -s` output included showing valid lat/lon, altitude, satellites |
| 3 | GPS method documented but no `cgps` output (student states it worked) |
| 1 | GPS attempted but failed — student documented the failure and reason |
| 0 | GPS not attempted, no mention |

**Note:** Award 3/5 if student used the no-GPS fallback (manual Google Maps pins) and documented why GPS was unavailable. Deduct GPS-dependent map points separately.

---

## Part 2 — Wardriving Session Evidence (25 pts)

### 2.1 Monitor Mode Active (3 pts)

| Score | Criteria |
|---|---|
| 3 | `airmon-ng start` output shown; monitor interface confirmed (`wlan0mon` or similar) |
| 1 | Monitor mode claimed but no output evidence |
| 0 | Not done |

### 2.2 Capture Session (10 pts)

| Score | Criteria |
|---|---|
| 10 | Exact airodump-ng command shown (with `--gpsd`, `-w`, `--output-format`); scan route described; session duration ≥ 45 min implied by timestamps |
| 7 | Command shown, route described, but duration short or GPS flag missing |
| 4 | Command shown but minimal route documentation |
| 0 | No evidence of an actual wardriving session |

**Anti-fab check:** Does the CSV excerpt contain networks with real signal-strength values (negative dBm numbers, varied)? Fabricated data typically shows unrealistic uniform values.

### 2.3 Minimum Network Count (5 pts)

| Score | Criteria |
|---|---|
| 5 | ≥ 15 unique networks in findings table |
| 3 | 10–14 networks |
| 1 | 5–9 networks |
| 0 | < 5 networks (likely session too short or card issues) |

### 2.4 Raw CSV Included (4 pts)

| Score | Criteria |
|---|---|
| 4 | First 20 rows of CSV in code block; BSSIDs anonymized (XX:XX:XX); SSIDs truncated |
| 2 | CSV included but not anonymized properly |
| 0 | No CSV evidence |

### 2.5 WPS Scan (3 pts)

| Score | Criteria |
|---|---|
| 3 | `wash` output included; networks with WPS noted |
| 1 | Wash run but output missing or empty with no explanation |
| 0 | WPS scan not performed |

---

## Part 3 — Map & Analysis (20 pts)

### 3.1 KML Generation (8 pts)

| Score | Criteria |
|---|---|
| 8 | `csv_to_kml.py` script output included (showing risk breakdown summary); KML file generated and named |
| 4 | KML mentioned and evidence it was run but no risk breakdown output |
| 2 | Attempted but failed due to no GPS data — with explanation |
| 0 | Not attempted |

### 3.2 Map Evidence (8 pts)

| Score | Criteria |
|---|---|
| 8 | Map screenshot or Google My Maps link included; color-coded markers visible; geographic distribution discussed |
| 5 | Map included but no analysis of geographic patterns |
| 2 | Map described textually without screenshot |
| 0 | No map |

### 3.3 OUI Vendor Lookup (4 pts)

| Score | Criteria |
|---|---|
| 4 | 5 notable networks with vendor identified; "notable because" column completed |
| 2 | Vendor lookup done for fewer than 5, or "notable because" column empty |
| 0 | Not done |

---

## Part 4 — Security Assessment Report (40 pts)

### 4.1 Executive Summary (5 pts)

| Score | Criteria |
|---|---|
| 5 | ≤ 1 page; non-technical; correct overall risk rating; top 2–3 findings; numbers present |
| 3 | Summary present but too technical, too long, or missing risk rating |
| 1 | Brief or vague |
| 0 | Missing |

### 4.2 Methodology (5 pts)

| Score | Criteria |
|---|---|
| 5 | Hardware, OS, tool versions, date, duration, area, limitations all documented |
| 3 | Most fields present; 1–2 missing |
| 1 | Only partial information |
| 0 | Missing |

### 4.3 Findings Table (15 pts)

| Criterion | Points |
|---|---|
| All networks present (matches network count from Part 2) | 3 |
| All required columns present | 3 |
| Risk column correctly assigned per the risk matrix | 6 |
| BSSIDs anonymized (XX:XX:XX on last 3 octets) | 2 |
| SSIDs anonymized (4 chars + `****`) | 1 |

**Risk verification:** Check at least 5 random rows. Open or WEP = CRITICAL, WPA = HIGH, WPA2+TKIP = MEDIUM, WPA2+CCMP = LOW or MEDIUM if WPS, WPA3 = MINIMAL. Deduct 1 pt per incorrectly classified network (max −6).

**Per-network findings (notable findings):** every CRITICAL/HIGH network must have a dedicated paragraph with analysis and recommendation. Deduct 2 pts from this section's total for each missing per-network finding.

### 4.4 Statistical Summary (5 pts)

| Score | Criteria |
|---|---|
| 5 | Protocol count table present; percentages correct (sum to 100%); WPS count included |
| 3 | Table present but percentages missing or incorrect |
| 1 | Summary paragraph only, no table |
| 0 | Missing |

### 4.6 Recommendations (5 pts)

| Score | Criteria |
|---|---|
| 5 | 5 recommendations; specific and actionable (include how-to); not generic |
| 3 | 5 recommendations but some generic ("use strong encryption") without specific guidance |
| 1 | Fewer than 3 recommendations or all generic |
| 0 | Missing |

### 4.7 Conclusion (5 pts)

| Score | Criteria |
|---|---|
| 5 | Reflects on real-world data; identifies patterns; analytical thinking beyond restating numbers |
| 3 | Present but mostly restates findings without reflection |
| 1 | Very brief or missing key observations |
| 0 | Missing |

---

## Part 5 — Lab Feedback (+5 bonus pts)

Award **full 5 points** for honest, substantive completion of all 5 sub-questions (5.1–5.5).

**Negative or critical feedback earns full credit** — the data is the goal.

Penalize only:
- Blank sections
- Single-word answers like "nothing" or "fine"
- Obvious copy-paste from another student

---

## Anti-Fabrication Checks (do this carefully)

The wardriving session must be real. Raise a fabrication flag if you see any of:

1. **Uniform signal strengths** — all networks at `-70 dBm` or all at the same value
2. **Templated SSIDs** — `Network1`, `Network2`, `WiFi-A`, `WiFi-B`
3. **Identical GPS coordinates** for all networks (copy-paste from one spot)
4. **Impossible timestamps** — future dates, middle of the night, or all the same second
5. **Wash output that doesn't match the CSV** — networks in `wash` that don't appear in the airodump-ng CSV
6. **40+ networks in a known rural area** — unlikely without driving
7. **BSSIDs with non-existent OUIs** — fake MAC prefixes
8. **CSV row count contradicts the findings table count**

If any of the above appear, flag in your grading and recommend the instructor probe the data live during the oral defense.

---

## Output Format

Return your grading as a Markdown report with:

1. **Total score** out of 105 (and equivalent /100 separately)
2. **Section-by-section breakdown** with point deductions explained
3. **Fabrication flags** (any of the 8 above triggered? cite the specific tell)
4. **Recommended oral defense focus** — 2–3 specific things the instructor should probe live

Score conservatively when in doubt. The oral defense is the final arbiter.

---

## Grade Summary Template

```
Student: _____________________
File: ________________________
Graded: ______________________

Part 1 — Setup:                  ___/15
  1.1 Monitor Mode:              ___/5
  1.2 Tool Versions:             ___/5
  1.3 GPS Fix:                   ___/5

Part 2 — Wardriving Session:     ___/25
  2.1 Monitor Mode Active:       ___/3
  2.2 Capture Session:           ___/10
  2.3 Network Count (≥15):       ___/5
  2.4 Raw CSV:                   ___/4
  2.5 WPS Scan:                  ___/3

Part 3 — Map & Analysis:         ___/20
  3.1 KML Generation:            ___/8
  3.2 Map Evidence:              ___/8
  3.3 OUI Lookup:                ___/4

Part 4 — Report:                 ___/40
  4.1 Executive Summary:         ___/5
  4.2 Methodology:               ___/5
  4.3 Findings Table:            ___/15
  4.4 Statistical Summary:       ___/5
  4.6 Recommendations:           ___/5
  4.7 Conclusion:                ___/5

BASE TOTAL:                      ___/100

Part 5 — Lab Feedback Bonus:     ___/5

TOTAL:                           ___/105

Fabrication flags raised: _________
Oral defense focus:       _________
```
