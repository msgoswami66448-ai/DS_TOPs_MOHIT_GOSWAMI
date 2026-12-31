USE society_db;

-- TASK 1: Build yearly totals per flat, then compare each flat with the average.
WITH flat_totals AS (
    SELECT
        m.flat_id,
        SUM(m.units_kwh) AS total_units,
        SUM(m.bill_inr) AS total_bill
    FROM meter_readings AS m
    GROUP BY m.flat_id
)
SELECT
    f.flat_id,
    f.tower,
    ft.total_units,
    ft.total_bill
FROM flat_totals AS ft
INNER JOIN flats AS f
    ON ft.flat_id = f.flat_id
WHERE ft.total_bill > (
    SELECT AVG(total_bill)
    FROM flat_totals
)
ORDER BY ft.total_bill DESC;
-- Expected flat count: 23 (same as Session 11 nested-subquery result).

-- TASK 2: Total units by tower, plus the overall society total.
WITH tower_totals AS (
    SELECT
        f.tower,
        SUM(m.units_kwh) AS tower_units
    FROM flats AS f
    INNER JOIN meter_readings AS m
        ON f.flat_id = m.flat_id
    GROUP BY f.tower
),
grand_total AS (
    SELECT
        SUM(units_kwh) AS total_units
    FROM meter_readings
)
SELECT
    tt.tower,
    tt.tower_units,
    ROUND(100.0 * tt.tower_units / gt.total_units, 1) AS share_pct
FROM tower_totals AS tt
CROSS JOIN grand_total AS gt
ORDER BY tt.tower;
-- Expected: 4 rows; share_pct values add to approximately 100.0%.

-- TASK 3: Generate month numbers 1 through 12 recursively and summarize each month.
WITH RECURSIVE months (month_no) AS (
    SELECT 1
    UNION ALL
    SELECT month_no + 1
    FROM months
    WHERE month_no < 12
)
SELECT
    months.month_no,
    SUM(m.units_kwh) AS total_units,
    SUM(m.bill_inr) AS total_bill
FROM months
LEFT JOIN meter_readings AS m
    ON EXTRACT(MONTH FROM m.reading_month) = months.month_no
   AND EXTRACT(YEAR FROM m.reading_month) = 2025
GROUP BY months.month_no
ORDER BY months.month_no;
-- Expected row count: 12 (January through December 2025).
