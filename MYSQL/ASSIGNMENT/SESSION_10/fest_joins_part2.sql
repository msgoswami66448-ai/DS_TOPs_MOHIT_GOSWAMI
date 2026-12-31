CREATE DATABASE IF NOT EXISTS fest_db;

USE fest_db;
SELECT DATABASE();
USE fest_db;

SHOW TABLES;
-- TASK 1: SELF JOIN.
-- Match each referred student (s) to the student who referred them (ref).
SELECT
    s.student_name AS student,
    ref.student_name AS referred_by_name
FROM students AS s
INNER JOIN students AS ref
    ON s.referred_by = ref.student_id
ORDER BY s.student_id;
-- Expected row count: 25 (same as COUNT(*) where referred_by IS NOT NULL).

-- TASK 2: Multiple JOINs, including an optional referrer.
-- LEFT JOIN keeps registrations whose student has no referrer.
SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    e.fee_inr,
    ref.student_name AS referred_by_name
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
LEFT JOIN students AS ref
    ON s.referred_by = ref.student_id
ORDER BY r.reg_id;
-- Expected row count: 200 (before the five duplicate registrations below).

-- TASK 3: Insert five intentional duplicate student/event pairs.
-- The original seed table has a UNIQUE(student_id, event_id) constraint.
-- Drop that constraint first so the assignment's duplicate pairs are allowed.
-- MySQL syntax (the database used in this Workbench exercise):
ALTER TABLE registrations DROP INDEX uq_student_event;
-- PostgreSQL equivalent, if running on PostgreSQL instead:
-- ALTER TABLE registrations DROP CONSTRAINT uq_student_event;
-- Each new registration copies an existing pair but uses a new reg_id.
-- Run this insert section only once.
INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
SELECT 201, student_id, event_id, reg_date
FROM registrations
WHERE reg_id = 1;

INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
SELECT 202, student_id, event_id, reg_date
FROM registrations
WHERE reg_id = 2;

INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
SELECT 203, student_id, event_id, reg_date
FROM registrations
WHERE reg_id = 3;

INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
SELECT 204, student_id, event_id, reg_date
FROM registrations
WHERE reg_id = 4;

INSERT INTO registrations (reg_id, student_id, event_id, reg_date)
SELECT 205, student_id, event_id, reg_date
FROM registrations
WHERE reg_id = 5;

-- Find student/event pairs that occur more than once.
SELECT
    s.student_name,
    e.event_name,
    COUNT(*) AS registration_count
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
GROUP BY
    r.student_id,
    r.event_id,
    s.student_name,
    e.event_name
HAVING COUNT(*) > 1
ORDER BY s.student_name, e.event_name;
-- Expected row count: 5; each registration_count must equal 2.

-- TASK 4: FULL OUTER JOIN equivalent for both MySQL and PostgreSQL.
-- LEFT JOIN includes all students; RIGHT JOIN includes all registrations.
-- UNION removes exact duplicate rows from the two result sets.
SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id
UNION
SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
RIGHT JOIN registrations AS r
    ON s.student_id = r.student_id
ORDER BY student_id, reg_id;
-- Expected row count: 215 (205 registrations + 10 students without registrations).USE fest_db;

