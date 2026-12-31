
USE auto_db;

-- =========================================================
-- Task 1: Daily total fare + previous day using LAG()
-- daily CTE should return 90 rows.
-- First day has NULL prev_day_fare and NULL change_inr.
-- =========================================================
WITH daily AS (
    SELECT
        trip_date,
        SUM(fare_inr) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
),
daily_lag AS (
    SELECT
        trip_date,
        total_fare_inr,
        LAG(total_fare_inr) OVER (ORDER BY trip_date) AS prev_day_fare
    FROM daily
)
SELECT
    trip_date,
    total_fare_inr,
    prev_day_fare,
    total_fare_inr - prev_day_fare AS change_inr
FROM daily_lag
ORDER BY trip_date
LIMIT 15;


-- =========================================================
-- Task 2: Find days where next day's fare is below 85%
-- of the current day's fare. Window result is filtered
-- in the outer SELECT, not in the same WHERE clause.
-- Result count for the supplied auto_seed.sql data: 19 days.
-- =========================================================
WITH daily AS (
    SELECT
        trip_date,
        SUM(fare_inr) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
),
daily_lead AS (
    SELECT
        trip_date,
        total_fare_inr,
        LEAD(total_fare_inr) OVER (ORDER BY trip_date) AS next_day_fare
    FROM daily
)
SELECT
    trip_date,
    total_fare_inr,
    next_day_fare
FROM daily_lead
WHERE next_day_fare < 0.85 * total_fare_inr
ORDER BY trip_date;

-- Expected number of qualifying days = 19.


-- =========================================================
-- Task 3: Running cumulative fare for all 90 days.
-- Last cumulative value and SUM(fare_inr) must match.
-- For the supplied auto_seed.sql data, both are 193460.00.
-- =========================================================
WITH daily AS (
    SELECT
        trip_date,
        SUM(fare_inr) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
)
SELECT
    trip_date,
    total_fare_inr,
    SUM(total_fare_inr) OVER (
        ORDER BY trip_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_fare_inr
FROM daily
ORDER BY trip_date;

-- Expected last cumulative_fare_inr = 193460.00
SELECT SUM(fare_inr) AS trips_total_fare_inr
FROM trips;
-- Expected trips_total_fare_inr = 193460.00


-- =========================================================
-- Task 4: Complete 90-day daily report.
-- Includes previous day, next day, cumulative fare,
-- and 7-day moving average (current day + 6 prior days).
-- Expected result rows = 90.
-- =========================================================
WITH daily AS (
    SELECT
        trip_date,
        SUM(fare_inr) AS total_fare_inr
    FROM trips
    GROUP BY trip_date
),
daily_windows AS (
    SELECT
        trip_date,
        total_fare_inr,
        LAG(total_fare_inr) OVER (
            ORDER BY trip_date
        ) AS prev_day_fare,
        LEAD(total_fare_inr) OVER (
            ORDER BY trip_date
        ) AS next_day_fare,
        SUM(total_fare_inr) OVER (
            ORDER BY trip_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_fare_inr,
        AVG(total_fare_inr) OVER (
            ORDER BY trip_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS ma7_fare_inr
    FROM daily
)
SELECT
    trip_date,
    total_fare_inr,
    prev_day_fare,
    next_day_fare,
    cumulative_fare_inr,
    ROUND(ma7_fare_inr, 2) AS ma7_fare_inr
FROM daily_windows
ORDER BY trip_date;

-- Expected report row count = 90.
