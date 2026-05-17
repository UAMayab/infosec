# Grading Rubric — Lab 12: Operation LAST TRANSMISSION
## TLS Hardening with OpenSSL and Apache — Summer 2026

**Total: 105 points (100 base + 5 lab feedback bonus) | Solo assignment**

You are grading a Markdown submission for the Summer 2026 TLS hardening lab. The student played a CipherWatch analyst hardening the BOSPHORUS Collective web portal in Istanbul. The expected submission follows `submission_template.md` and covers 6 graded parts + 1 feedback part.

---

## Part 1 — HTTP Plaintext Capture (15 pts)

### 1.1 tcpdump Capture (8 pts)

| Score | Criteria |
|---|---|
| 8 | `tcpdump` output included in code block; plaintext HTTP request visible (headers readable as ASCII); `Authorization` header present in the capture |
| 5 | tcpdump output included but partial — headers visible but Authorization header missing |
| 2 | tcpdump ran but output not included or binary/unreadable (missing `-A` flag) |
| 0 | Not done |

### 1.2 Credential Decoding (4 pts)

| Score | Criteria |
|---|---|
| 4 | `base64 -d` output included showing `bosphorus:gece2026`; student identifies username and password |
| 2 | Decoded string present but not identified as username:password |
| 0 | Not decoded |

### 1.3 Interceptor Analysis (3 pts)

| Score | Criteria |
|---|---|
| 3 | Student correctly identifies what was exposed: URL, credentials, page content, headers; articulates the security risk |
| 1 | Partial analysis — names some exposed data but not all |
| 0 | Missing |

---

## Part 2 — Key & Certificate Generation (20 pts)

### 2.1 Private Key (5 pts)

| Score | Criteria |
|---|---|
| 5 | `openssl genrsa` command shown with 4096-bit key; `openssl rsa -check` output included showing "RSA key ok" |
| 3 | Key generated but size not 4096 bits, or `-check` output missing |
| 0 | Not done |

### 2.2 Certificate Generation (5 pts)

| Score | Criteria |
|---|---|
| 5 | `openssl req -new -x509` command shown; all subject fields present (C, ST, L, O, OU, CN); `-days 365` or similar included |
| 3 | Certificate generated but subject fields incomplete or CN wrong/missing |
| 0 | Not done |

### 2.3 Certificate Inspection (10 pts)

| Criterion | Points |
|---|---|
| Full `openssl x509 -text -noout` output included in code block | 5 |
| Issuer + Subject + Serial + Validity + Public Key alg/size + Signature alg all identified | 5 |

Deduct 1 pt per missing field. Issuer and Subject should be identical for a self-signed cert — if student notes this and explains, award full credit for those fields.

---

## Part 3 — Apache TLS Configuration (20 pts)

### 3.1 Modules Enabled (3 pts)

| Score | Criteria |
|---|---|
| 3 | Both `a2enmod ssl` and `a2enmod headers` shown |
| 1 | Only ssl module enabled |
| 0 | Missing |

### 3.2 SSL VirtualHost Configuration (12 pts)

| Criterion | Points |
|---|---|
| `<VirtualHost *:443>` present | 1 |
| `SSLEngine on` present | 2 |
| `SSLCertificateFile` points to correct path (`/etc/ssl/certs/bosphorus.crt` or equivalent) | 3 |
| `SSLCertificateKeyFile` points to correct path (`/etc/ssl/private/bosphorus.key` or equivalent) | 3 |
| `ServerName` set | 1 |
| `DocumentRoot` set | 1 |
| `apache2ctl configtest` output shows "Syntax OK" | 1 |

### 3.3 HTTPS Verified Working (5 pts)

| Score | Criteria |
|---|---|
| 5 | `curl -k https://localhost` output shows BOSPHORUS page HTML; `openssl s_client` output shows correct Subject/Issuer |
| 3 | One of the two verification commands present |
| 0 | No verification evidence |

---

## Part 4 — Redirect & HSTS (15 pts)

### 4.1 HTTP Redirect (8 pts)

| Score | Criteria |
|---|---|
| 8 | `000-default.conf` shows `Redirect permanent` or `Redirect 301`; `curl -v http://localhost` shows `301 Moved Permanently` + `Location: https://...` |
| 5 | Redirect configured but curl evidence missing or wrong status code |
| 2 | Config present, not tested |
| 0 | Missing |

### 4.2 HSTS Header (7 pts)

| Score | Criteria |
|---|---|
| 7 | `Header always set Strict-Transport-Security` in SSL vhost; `curl -I https://localhost` shows `Strict-Transport-Security` header; `max-age ≥ 31536000` |
| 4 | Header configured but not verified with curl, or max-age too small |
| 2 | HSTS mentioned but not implemented |
| 0 | Missing |

---

## Part 5 — TLS Hardening (15 pts)

### 5.1 Protocol Directives (5 pts)

| Score | Criteria |
|---|---|
| 5 | `SSLProtocol all -SSLv2 -SSLv3 -TLSv1 -TLSv1.1` in SSL vhost; `SSLCipherSuite` with at least 3 ECDHE/DHE suites |
| 3 | Protocol restriction present but cipher suite missing or minimal |
| 1 | Directive present but incorrect syntax |
| 0 | Missing |

### 5.2 nmap Verification (6 pts)

| Score | Criteria |
|---|---|
| 6 | `nmap --script ssl-enum-ciphers -p 443 localhost` output included; TLS 1.0 and 1.1 **absent**; TLS 1.2 and/or 1.3 **present** |
| 4 | nmap output present but TLS 1.0/1.1 still listed (directive not applied) |
| 2 | nmap ran but output not clearly showing protocol list |
| 0 | Not done |

### 5.3 openssl s_client Protocol Tests (4 pts)

| Score | Criteria |
|---|---|
| 4 | All four `openssl s_client` tests shown; TLS 1.0/1.1 show failure/rejection; TLS 1.2 or 1.3 show "CONNECTED" or protocol/cipher line |
| 2 | Tests shown but results not clearly interpreted |
| 0 | Not done |

**Note:** On Ubuntu 22.04, system-level OpenSSL 3.x rejects TLS 1.0/1.1 at the client side before reaching the server. Award full credit if the student notes this and relies on nmap for server-side verification.

---

## Part 6 — Before / After Comparison (15 pts)

### 6.1 HTTPS Capture (4 pts)

| Score | Criteria |
|---|---|
| 4 | `tcpdump -A port 443` output included; clearly ciphertext / unreadable (no plaintext HTTP headers visible) |
| 2 | Capture attempted but missing or shows unexpected plaintext |
| 0 | Not done |

### 6.2 Side-by-Side Comparison (4 pts)

| Score | Criteria |
|---|---|
| 4 | Student explicitly contrasts HTTP (plaintext visible) vs HTTPS (encrypted noise); answers all four comparison questions |
| 2 | Comparison present but incomplete |
| 0 | Missing |

### 6.3 Written Analysis (7 pts)

| Score | Criteria |
|---|---|
| 7 | All four analysis topics addressed (interceptor access, what TLS hides/doesn't hide, `-k` flag risk, HSTS purpose); ≥ 200 words; technically accurate |
| 5 | Three of four topics; accurate |
| 3 | Two topics; partially accurate |
| 1 | Very brief or mostly incorrect |
| 0 | Missing |

**Key technical check:** Student MUST note that the destination IP and port remain visible in HTTPS captures (TLS encrypts the payload, not the IP/TCP headers). Award 0 on the "what TLS hides" sub-topic if this is not mentioned.

---

## Part 7 — Lab Feedback (+5 bonus pts)

Award **full 5 points** for honest, substantive completion of all 5 sub-questions (7.1–7.5).

**Negative or critical feedback earns full credit** — the data is the goal.

Penalize only:
- Blank sections
- Single-word answers like "nothing" or "fine"
- Obvious copy-paste from another student

---

## Fabrication / Anti-Cheating Detection

This lab is technically reproducible — if a student's commands and outputs don't match, it's a signal. Raise a flag if:

1. **Hostname tells:** Output references `svoboda` or `SVOBODA Network` (Spring's NorthStar of TLS — proves the student copied a Spring writeup). Current lab uses `bosphorus` / `BOSPHORUS Collective`.
2. **Path tells:** Cert paths reference `/etc/ssl/certs/svoboda.crt` or `svoboda.key` — Spring artifacts. Current lab uses `bosphorus.crt` / `bosphorus.key`.
3. **Subject field tells:** Cert C=CZ, ST=Prague, O=SVOBODA Network — Spring values. Current lab expects C=TR, ST=Istanbul, O=BOSPHORUS Collective.
4. **Base64 cred tells:** Encoded credential is `c3Zvb29kYTpzZWNyZXQxMjM=` (Spring) instead of `Ym9zcGhvcnVzOmdlY2UyMDI2` (this lab).
5. **HTTP capture shows no actual request:** student may not have run `tcpdump -A` and is making up output.
6. **HTTPS capture looks identical to HTTP:** student may be capturing HTTP on port 443 — implies Apache misconfiguration OR fabrication.
7. **All verification outputs missing but conclusions claim success.**

If any flag, mention specifically in your grading and recommend the instructor probe live during the oral defense.

---

## Output Format

Return your grading as a Markdown report with:

1. **Total score** out of 105 (and equivalent /100 separately)
2. **Section-by-section breakdown** with point deductions explained
3. **Fabrication flags** (any of the 7 above triggered? cite the specific tell)
4. **Recommended oral defense focus** — 2–3 specific things the instructor should probe live

Score conservatively when in doubt. The oral defense is the final arbiter.

---

## Grade Summary Template

```
Student: _____________________
File: ________________________
Graded: ______________________

Part 1 — HTTP Plaintext Capture:    ___/15
  1.1 tcpdump capture:              ___/8
  1.2 Credential decoded:           ___/4
  1.3 Interceptor analysis:         ___/3

Part 2 — Key & Certificate:         ___/20
  2.1 RSA private key:              ___/5
  2.2 Certificate generation:       ___/5
  2.3 Certificate inspection:       ___/10

Part 3 — Apache TLS Config:         ___/20
  3.1 Modules enabled:              ___/3
  3.2 SSL VirtualHost config:       ___/12
  3.3 HTTPS verified working:       ___/5

Part 4 — Redirect & HSTS:           ___/15
  4.1 HTTP → HTTPS redirect:        ___/8
  4.2 HSTS header:                  ___/7

Part 5 — TLS Hardening:             ___/15
  5.1 Protocol directives:          ___/5
  5.2 nmap verification:            ___/6
  5.3 openssl s_client tests:       ___/4

Part 6 — Before/After Comparison:   ___/15
  6.1 HTTPS capture:                ___/4
  6.2 Side-by-side:                 ___/4
  6.3 Written analysis:             ___/7

BASE TOTAL:                         ___/100

Part 7 — Lab Feedback Bonus:        ___/5

TOTAL:                              ___/105

Fabrication flags raised: _________
Oral defense focus:       _________
```
