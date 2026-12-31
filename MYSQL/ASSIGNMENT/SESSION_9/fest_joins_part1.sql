-- fest_joins_part1.sql
-- MySQL 8.0+ / PostgreSQL-compatible JOIN practice.
-- Run fest_seed.sql first so that fest_db and its tables exist.

USE fest_db;

-- TASK 2: INNER JOIN registrations to students and events.
-- Every registration has a matching student and event: expected 200 rows.
SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    e.fee_inr,
    r.reg_date
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
ORDER BY r.reg_id;
-- Expected row count: 200.

-- TASK 3: Students who have never registered for an event.
-- LEFT JOIN keeps every student; unmatched registrations have NULL reg_id.
SELECT
    s.student_id,
    s.student_name,
    s.branch,
    s.year
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id
WHERE r.reg_id IS NULL
ORDER BY s.student_id;
-- Expected row count: 10; expected student_id values: 51, 52, 53, 54, 55, 56, 57, 58, 59, 60.

-- TASK 4: Events nobody registered for.
-- RIGHT JOIN keeps every row from events (the table after RIGHT JOIN).
SELECT
    e.event_id,
    e.event_name,
    e.fee_inr,
    e.hall
FROM registrations AS r
RIGHT JOIN events AS e
    ON r.event_id = e.event_id
WHERE r.reg_id IS NULL
ORDER BY e.event_id;
-- Expected row count: 2; expected event_id values: 7, 8.
