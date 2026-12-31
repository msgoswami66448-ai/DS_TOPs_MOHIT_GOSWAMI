-- Gym interview questions and optimization basics
USE gym_db;

-- =========================================================
-- Q1. Members who have never visited the gym (expected 40 rows)
-- =========================================================
SELECT
    m.member_id,
    m.member_name,
    m.plan_id,
    m.email
FROM members AS m
LEFT JOIN visits AS v
    ON v.member_id = m.member_id
WHERE v.member_id IS NULL
ORDER BY m.member_id;


-- =========================================================
-- Q2. Second-highest distinct plan fee (expected 1 row: 3900)
-- No LIMIT or OFFSET used.
-- =========================================================
SELECT MAX(fee_inr) AS second_highest_fee_inr
FROM plans
WHERE fee_inr < (SELECT MAX(fee_inr) FROM plans);


-- =========================================================
-- Q3. Emails shared by more than one member (expected 5 rows)
-- =========================================================
SELECT
    email,
    COUNT(*) AS member_count
FROM members
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY email;


-- =========================================================
-- Q4. Top 3 members by visit count within each plan.
-- DENSE_RANK keeps ties; the result can contain more than 12 rows.
-- =========================================================
WITH member_visit_counts AS (
    SELECT
        m.member_id,
        m.member_name,
        m.plan_id,
        COUNT(v.visit_id) AS visit_count
    FROM members AS m
    LEFT JOIN visits AS v
        ON v.member_id = m.member_id
    GROUP BY m.member_id, m.member_name, m.plan_id
),
ranked_member_visits AS (
    SELECT
        member_id,
        member_name,
        plan_id,
        visit_count,
        DENSE_RANK() OVER (
            PARTITION BY plan_id
            ORDER BY visit_count DESC
        ) AS visit_rank
    FROM member_visit_counts
)
SELECT
    member_id,
    member_name,
    plan_id,
    visit_count,
    visit_rank
FROM ranked_member_visits
WHERE visit_rank BETWEEN 1 AND 3
ORDER BY plan_id, visit_rank, member_id;

-- Validated Q4 row count on generated seed data: 14 rows (DENSE_RANK ties retained).


-- =========================================================
-- Q5. Optimization basics: compare EXPLAIN before and after index.
-- Run ANALYZE TABLE first so MySQL has current table statistics.
-- =========================================================
ANALYZE TABLE visits;

-- EXPLAIN BEFORE index:
EXPLAIN
SELECT visit_id, visit_date
FROM visits
WHERE member_id = 25;

-- MySQL plan note (verify exact values in your Workbench):
-- Before index, the expected access type is ALL and key is NULL
-- (full table scan; estimated rows may vary by MySQL version/statistics).


-- Create the requested index.
CREATE INDEX idx_visits_member_id ON visits (member_id);

-- EXPLAIN AFTER index:
EXPLAIN
SELECT visit_id, visit_date
FROM visits
WHERE member_id = 25;

-- MySQL plan note (verify exact values in your Workbench):
-- After index, the expected access type is ref and key is idx_visits_member_id
-- (indexed lookup; estimated rows may vary by MySQL version/statistics).

-- If this file is rerun, the CREATE INDEX statement will report that the
-- index already exists. Run the CREATE INDEX statement only once, or check
-- SHOW INDEX FROM visits before recreating it.
