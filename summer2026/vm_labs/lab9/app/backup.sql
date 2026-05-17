-- VITALIS Regional Health — Database Backup
-- Generated: 2026-04-18 02:00:01 UTC
-- Host: db-prod-01.vitalishealth.internal
-- Database: vitalis_prod
-- Server version: SQLite 3.45.1
-- WARNING: Contains sensitive PHI references. INTERNAL USE ONLY (HIPAA §164.308).

PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS users (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  username  TEXT NOT NULL UNIQUE,
  email     TEXT NOT NULL UNIQUE,
  password  TEXT NOT NULL,
  role      TEXT NOT NULL DEFAULT 'patient',
  full_name TEXT NOT NULL
);

INSERT INTO users VALUES(1,'m.lopez','maria.lopez@example.org','482c811da5d5b4bc6d497ffa98491e38','patient','Maria Lopez');
INSERT INTO users VALUES(2,'r.kim','robert.kim@example.org','d8578edf8458ce06fbc5bb76a58c5ca4','patient','Robert Kim');
INSERT INTO users VALUES(3,'dr.vance','c.vance@vitalishealth.org','0571749e2ac330a7455809c6b0e7af90','cmo','Dr. Catherine Vance');
INSERT INTO users VALUES(4,'admin','admin@vitalishealth.org','0192023a7bbd73250516f069df18b500','admin','System Administrator');

CREATE TABLE IF NOT EXISTS patient_records (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id     INTEGER NOT NULL REFERENCES users(id),
  mrn         TEXT NOT NULL UNIQUE,
  record_type TEXT NOT NULL DEFAULT 'general',
  last_visit  TEXT
);

INSERT INTO patient_records VALUES(1,1,'MRN-100-442-7701','general','2026-03-15');
INSERT INTO patient_records VALUES(2,1,'MRN-100-442-7702','specialty','2025-11-22');
INSERT INTO patient_records VALUES(3,2,'MRN-100-553-8801','general','2026-02-08');
INSERT INTO patient_records VALUES(4,2,'MRN-100-553-8802','mental_health','2026-01-30');
INSERT INTO patient_records VALUES(5,3,'MRN-100-001-0010','general','2026-04-01');
INSERT INTO patient_records VALUES(6,3,'MRN-100-001-0011','executive_phys','2026-03-20');
INSERT INTO patient_records VALUES(7,3,'MRN-100-001-0012','confidential','2026-04-10');
INSERT INTO patient_records VALUES(8,4,'MRN-100-000-0001','system_account',NULL);

COMMIT;
