'use strict';

const Database = require('better-sqlite3');
const path     = require('path');
const crypto   = require('crypto');
const fs       = require('fs');

const DB_PATH = process.env.DB_PATH || path.join(__dirname, 'vitalis.db');

const dbDir = path.dirname(DB_PATH);
if (!fs.existsSync(dbDir)) fs.mkdirSync(dbDir, { recursive: true });

const db = new Database(DB_PATH);

db.pragma('journal_mode = WAL');
db.pragma('foreign_keys = ON');

function md5(str) {
  return crypto.createHash('md5').update(str).digest('hex');
}

db.exec(`
  CREATE TABLE IF NOT EXISTS users (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    username   TEXT    NOT NULL UNIQUE,
    email      TEXT    NOT NULL UNIQUE,
    password   TEXT    NOT NULL,
    role       TEXT    NOT NULL DEFAULT 'patient',
    full_name  TEXT    NOT NULL
  );

  CREATE TABLE IF NOT EXISTS patient_records (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id        INTEGER NOT NULL REFERENCES users(id),
    mrn            TEXT    NOT NULL UNIQUE,
    record_type    TEXT    NOT NULL DEFAULT 'general',
    last_visit     TEXT
  );

  CREATE TABLE IF NOT EXISTS visits (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    record_id     INTEGER NOT NULL REFERENCES patient_records(id),
    date          TEXT    NOT NULL,
    description   TEXT    NOT NULL,
    copay         REAL    NOT NULL,
    balance_after REAL    NOT NULL,
    notes         TEXT    DEFAULT NULL
  );

  CREATE TABLE IF NOT EXISTS phi_archive (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    secret_name TEXT NOT NULL,
    flag        TEXT NOT NULL
  );
`);

const insertUser   = db.prepare('INSERT OR IGNORE INTO users (username, email, password, role, full_name) VALUES (?, ?, ?, ?, ?)');
const insertRecord = db.prepare('INSERT OR IGNORE INTO patient_records (id, user_id, mrn, record_type, last_visit) VALUES (?, ?, ?, ?, ?)');
const insertVisit  = db.prepare('INSERT OR IGNORE INTO visits (id, record_id, date, description, copay, balance_after, notes) VALUES (?, ?, ?, ?, ?, ?, ?)');
const insertArchive= db.prepare('INSERT OR IGNORE INTO phi_archive (id, secret_name, flag) VALUES (?, ?, ?)');

const seed = db.transaction(() => {
  // Same MD5 hashes as Spring's NorthStar for crackability (rockyou-trivial)
  // Passwords: password123, qwerty, sunshine, admin123
  insertUser.run('m.lopez',   'maria.lopez@example.org',     md5('password123'), 'patient', 'Maria Lopez');
  insertUser.run('r.kim',     'robert.kim@example.org',      md5('qwerty'),      'patient', 'Robert Kim');
  insertUser.run('dr.vance',  'c.vance@vitalishealth.org',   md5('sunshine'),    'cmo',     'Dr. Catherine Vance');
  insertUser.run('admin',     'admin@vitalishealth.org',     md5('admin123'),    'admin',   'System Administrator');

  const maria = db.prepare("SELECT id FROM users WHERE username='m.lopez'").get();
  const rob   = db.prepare("SELECT id FROM users WHERE username='r.kim'").get();
  const vance = db.prepare("SELECT id FROM users WHERE username='dr.vance'").get();
  const admin = db.prepare("SELECT id FROM users WHERE username='admin'").get();

  insertRecord.run(1, maria.id, 'MRN-100-442-7701', 'general',         '2026-03-15');
  insertRecord.run(2, maria.id, 'MRN-100-442-7702', 'specialty',       '2025-11-22');
  insertRecord.run(3, rob.id,   'MRN-100-553-8801', 'general',         '2026-02-08');
  insertRecord.run(4, rob.id,   'MRN-100-553-8802', 'mental_health',   '2026-01-30');
  insertRecord.run(5, vance.id, 'MRN-100-001-0010', 'general',         '2026-04-01');
  insertRecord.run(6, vance.id, 'MRN-100-001-0011', 'executive_phys',  '2026-03-20');
  insertRecord.run(7, vance.id, 'MRN-100-001-0012', 'confidential',    '2026-04-10');
  insertRecord.run(8, admin.id, 'MRN-100-000-0001', 'system_account',  null);

  // Maria's visits (normal)
  insertVisit.run(1, 1, '2026-01-12', 'Annual physical examination',          25.00,   25.00, null);
  insertVisit.run(2, 1, '2026-02-04', 'Flu vaccination — administered',        0.00,   25.00, null);
  insertVisit.run(3, 1, '2026-02-18', 'Lab work — CBC + lipid panel',         15.00,   40.00, null);
  insertVisit.run(4, 1, '2026-03-02', 'Follow-up — primary care',             25.00,   65.00, null);
  insertVisit.run(5, 1, '2026-03-15', 'Telehealth consult — Dr. Patel',       15.00,   80.00, null);
  insertVisit.run(6, 1, '2026-03-22', 'Prescription refill — Lisinopril',      0.00,   80.00, null);
  insertVisit.run(7, 1, '2026-04-05', 'Annual eye exam — referral',           25.00,  105.00, null);

  // CMO confidential record (record_id=7) — IDOR target; flag in notes of visit 11
  insertVisit.run(8,  7, '2025-10-01', 'Executive physical — baseline',        0.00,    0.00, null);
  insertVisit.run(9,  7, '2025-11-15', 'Confidential consult — administrative', 0.00,    0.00, null);
  insertVisit.run(10, 7, '2025-12-01', 'Records review — internal audit',       0.00,    0.00, null);
  insertVisit.run(11, 7, '2026-01-03', 'Internal review — audit ref',           0.00,    0.00,
    'INTERNAL: HIPAA audit case #2026-CMO-01. FLAG{1d0r_vs_cm0_p4t13nt_r3c0rd}');

  // phi_archive — UNION SQLi target
  insertArchive.run(1, 'q4_phi_master_export',     'FLAG{un10n_3xtr4cts_ph1_4rch1v3}');
  insertArchive.run(2, 'epic_integration_key',     'REDACTED-EPIC-KEY-7f3a9b2c');
  insertArchive.run(3, 'hl7_signing_cert_backup',  'REDACTED-HL7-CERT-4421');
});

seed();

module.exports = db;
