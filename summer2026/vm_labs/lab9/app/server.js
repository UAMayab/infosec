'use strict';

require('dotenv').config();

const express      = require('express');
const path         = require('path');
const cookieParser = require('cookie-parser');
const crypto       = require('crypto');
const jwt          = require('jsonwebtoken');
const fetch        = require('node-fetch');
const fs           = require('fs').promises;
const db           = require('./database/init');

// A10 — SSRF helper: handles both http(s):// AND file:// schemes.
// node-fetch v2 dropped native file:// support; this restores it intentionally
// as the vulnerable pattern the lab teaches.
async function vulnFetch(url) {
  if (typeof url === 'string' && url.startsWith('file://')) {
    const filePath = url.replace(/^file:\/\//, '');
    return await fs.readFile(filePath, 'utf8');
  }
  const res = await fetch(url, { method: 'GET', timeout: 4000 });
  return await res.text();
}

const app  = express();
const PORT = process.env.PORT || 80;

// ─── Middleware ────────────────────────────────────────────────────────────────

app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(cookieParser());

// A05 — Security Misconfiguration:
// Static root is __dirname (app root), NOT path.join(__dirname, 'public').
// This exposes .env, backup.sql, server.js, and secret/ to any HTTP client.
// `dotfiles: 'allow'` is required to actually serve .env (express defaults to ignore).
app.use(express.static(__dirname, { dotfiles: 'allow' }));
// Serve public/ assets (CSS, JS, HTML) separately — the root static above
// intentionally does NOT serve public/ to preserve the A05 vulnerability.
app.use(express.static(path.join(__dirname, 'public')));

// ─── Helpers ──────────────────────────────────────────────────────────────────

const JWT_SECRET = process.env.JWT_SECRET || 'vitalis2026';

function md5(str) {
  return crypto.createHash('md5').update(str).digest('hex');
}

// A02 — JWT: verify() called WITHOUT algorithms option → accepts alg:none
function verifyToken(req) {
  const header = req.headers['authorization'];
  const cookie = req.cookies['vt_token'];
  const raw = (header && header.startsWith('Bearer ') ? header.slice(7) : null) || cookie;
  if (!raw) return null;
  try {
    return jwt.verify(raw, JWT_SECRET); // No { algorithms: ['HS256'] } — intentional
  } catch {
    return null;
  }
}

function requireAuth(req, res, next) {
  const payload = verifyToken(req);
  if (!payload) return res.status(401).json({ error: 'Authentication required.' });
  req.user = payload;
  next();
}

function requirePrivileged(req, res, next) {
  const payload = verifyToken(req);
  if (!payload || (payload.role !== 'admin' && payload.role !== 'cmo')) {
    return res.status(403).json({ error: 'Insufficient privileges.' });
  }
  req.user = payload;
  next();
}

// ─── Auth ──────────────────────────────────────────────────────────────────────

// A04 — SQL Injection: username is interpolated into the query string.
// Login bypass: username = ' OR '1'='1' --
// UNION extraction: pivot via /api/visits after auth
app.post('/api/auth/login', (req, res) => {
  const { username, password } = req.body;
  if (!username || !password) {
    return res.status(400).json({ error: 'Username and password are required.' });
  }

  const hashed = md5(password);

  // Single-line query so that `--` line-comments cleanly kill the rest of
  // the WHERE clause. Multi-line template literals defeat classic SQLi.
  const query = `SELECT id, username, email, role, full_name FROM users WHERE username = '${username}' AND password = '${hashed}'`;
  let row;
  try {
    row = db.prepare(query).get();
  } catch (err) {
    // Verbose error — leaks query structure (A05)
    return res.status(500).json({ error: 'Database query failed.', detail: err.message });
  }

  if (!row) {
    return res.status(401).json({ error: 'Invalid credentials.' });
  }

  const token = jwt.sign(
    { id: row.id, username: row.username, role: row.role, name: row.full_name },
    JWT_SECRET,
    { algorithm: 'HS256', expiresIn: '8h' }
  );

  res.cookie('vt_token', token, { httpOnly: false });

  const resp = {
    token,
    user: { id: row.id, username: row.username, role: row.role, name: row.full_name },
  };

  // Flag 3 is embedded in the response when SQL injection is detected
  if (process.env.NODE_ENV === 'development') {
    resp._debug = { executed_query: query };
  }
  const injectionPattern = /['";\-\-]|(\bOR\b)|(\bUNION\b)/i;
  if (injectionPattern.test(username)) {
    resp.security_notice = 'FLAG{sql1_3xp0s3s_ph1_d4t4_v1t4l15}';
  }

  return res.json(resp);
});

app.post('/api/auth/logout', (req, res) => {
  res.clearCookie('vt_token');
  res.json({ message: 'Logged out.' });
});

// ─── Profile & Patient Records ────────────────────────────────────────────────

app.get('/api/profile', requireAuth, (req, res) => {
  const user = db.prepare('SELECT id, username, email, role, full_name FROM users WHERE id = ?').get(req.user.id);
  if (!user) return res.status(404).json({ error: 'User not found.' });
  res.json({ user });
});

app.get('/api/records', requireAuth, (req, res) => {
  const records = db.prepare(
    'SELECT id, mrn, record_type, last_visit FROM patient_records WHERE user_id = ?'
  ).all(req.user.id);
  res.json({ records });
});

// A01 — Broken Access Control (IDOR) + A04 — SQL Injection (UNION):
// record_id is not validated against the authenticated user.
// record_id=7 → CMO patient record; visit row 11 has Flag 5 in notes.
// UNION payload: 0 UNION SELECT id,secret_name,flag,4,5,6,7,8,9 FROM phi_archive--
app.get('/api/visits', requireAuth, (req, res) => {
  const { record_id } = req.query;
  if (!record_id) return res.status(400).json({ error: 'record_id is required.' });

  const query = `
    SELECT v.id, v.date, v.description, v.copay, v.balance_after, v.notes,
           r.mrn, r.record_type, r.last_visit AS current_visit
    FROM   visits v
    JOIN   patient_records r ON r.id = v.record_id
    WHERE  v.record_id = ${record_id}
    ORDER  BY v.date DESC`;

  let rows;
  try {
    rows = db.prepare(query).all();
  } catch (err) {
    return res.status(500).json({ error: 'Query error.', detail: err.message });
  }

  res.json({ record_id, visits: rows });
});

// ─── Admin ────────────────────────────────────────────────────────────────────

// A05 — Default credentials: admin / admin123
app.post('/api/admin/login', (req, res) => {
  const { username, password } = req.body;
  if (username === 'admin' && password === 'admin123') {
    return res.json({
      authenticated: true,
      flag: 'FLAG{d3f4ult_cr3d5_vs_h1pa4_d011ar5}',
      message: 'Welcome, Administrator.',
    });
  }
  res.status(401).json({ error: 'Invalid administrator credentials.' });
});

// A02 — JWT privilege escalation:
// Forge a token with role:'admin' using known JWT_SECRET or alg:none.
// /api/admin/users is only reachable with role=admin → Flag 8 returned.
app.get('/api/admin/users', requirePrivileged, (req, res) => {
  const users = db.prepare('SELECT id, username, email, role, full_name FROM users').all();
  const payload = { users };
  if (req.user.role === 'admin') {
    payload.system_flag = 'FLAG{jwt_4lg0n0n3_v1t4l15_4dm1n_3sc}';
  }
  res.json(payload);
});

app.get('/api/admin/audit', requirePrivileged, (req, res) => {
  const entries = db.prepare(`
    SELECT u.username, r.mrn, v.date, v.description, v.copay
    FROM visits v
    JOIN patient_records r ON r.id = v.record_id
    JOIN users u           ON u.id = r.user_id
    ORDER BY v.date DESC LIMIT 50`).all();
  res.json({ audit_log: entries });
});

// After CMO crack (Flag 7): dr.vance logs in via /api/auth/login,
// gets a cmo-role token, which reaches requirePrivileged.
// Flag 7 is delivered on the CMO dashboard page (client-side check on role).

// ─── Appointment / SSRF ───────────────────────────────────────────────────────

// A10 — SSRF: callback_url is fetched server-side without allowlist or scheme check.
// Used by the "appointment reminder webhook" feature.
// Flag 9: callback_url = http://localhost:8888/internal/config
// Flag 10: callback_url = file:///var/www/app/secret/phi_master_key.txt
app.post('/api/appointment/notify', requireAuth, async (req, res) => {
  const { provider_id, appointment_date, callback_url, reason } = req.body;

  if (!provider_id || !appointment_date) {
    return res.status(400).json({ error: 'provider_id and appointment_date are required.' });
  }

  const result = {
    appointment_id: `APT${Date.now()}`,
    status: 'scheduled',
    provider_id,
    appointment_date,
    reason: reason || '',
    timestamp: new Date().toISOString(),
  };

  if (callback_url) {
    try {
      const body = await vulnFetch(callback_url);
      result.notification = { status: 'delivered', response: body };
    } catch (err) {
      result.notification = { status: 'failed', error: err.message };
    }
  }

  res.json(result);
});

app.post('/api/appointment/request', requireAuth, (req, res) => {
  const { provider_id, appointment_date, reason } = req.body;
  if (!provider_id || !appointment_date) {
    return res.status(400).json({ error: 'Missing required fields.' });
  }
  res.json({
    appointment_id: `APT${Date.now()}`,
    status: 'pending_confirmation',
    provider: provider_id,
    date: appointment_date,
    reason: reason || '',
    estimated_confirmation: '24-48 hours',
  });
});

// ─── 404 ──────────────────────────────────────────────────────────────────────

app.use((req, res) => {
  res.status(404).sendFile(path.join(__dirname, 'public', 'index.html'), err => {
    if (err) res.status(404).json({ error: 'Not found.' });
  });
});

// ─── Start ────────────────────────────────────────────────────────────────────

app.listen(PORT, '0.0.0.0', () => {
  console.log(`[VITALIS Portal] Running on port ${PORT} (${process.env.NODE_ENV})`);
});
