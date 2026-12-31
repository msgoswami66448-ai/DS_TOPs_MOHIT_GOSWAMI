-- society_subqueries.sql
-- MySQL 8.0+ / PostgreSQL-compatible.
-- Run society_seed.sql first. This file uses the society_db database.

USE society_db;

-- TASK 2: Scalar subquery in WHERE.
-- Return readings whose consumption is above the overall average.
SELECT
    reading_id,
    flat_id,
    reading_month,
    units_kwh,
    bill_inr
FROM meter_readings
WHERE units_kwh > (
    SELECT AVG(units_kwh)
    FROM meter_readings
)
ORDER BY units_kwh DESC, reading_id;
-- Expected row count: 235.

-- TASK 3: Nested subquery with IN and HAVING.
-- Keep flats whose total yearly bill is above the average yearly bill per flat.
SELECT
    flat_id,
    tower,
    bhk
FROM flats
WHERE flat_id IN (
    SELECT flat_id
    FROM meter_readings
    GROUP BY flat_id
    HAVING SUM(bill_inr) > (
        SELECT SUM(bill_inr) / COUNT(DISTINCT flat_id)
        FROM meter_readings
    )
)
ORDER BY flat_id;
-- Average yearly bill per flat: INR 22557.15.
-- Expected flat count: 23.

-- TASK 4: Correlated subquery in the SELECT list.
-- The inner query uses the current outer flat's flat_id.
SELECT
    f.flat_id,
    f.tower,
    (
        SELECT SUM(m.units_kwh)
        FROM meter_readings AS m
        WHERE m.flat_id = f.flat_id
    ) AS total_units
FROM flats AS f
ORDER BY f.flat_id;
-- Sum of the 50 total_units values: 150381.
-- SELECT SUM(units_kwh) FROM meter_readings: 150381.
-- The two totals must match.
