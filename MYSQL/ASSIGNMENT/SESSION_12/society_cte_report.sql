
USE society_db;

WITH
-- CTE 1: Calculate the yearly electricity units used by each flat.
flat_totals AS (
    SELECT
        f.flat_id,
        f.tower,
        SUM(m.units_kwh) AS total_units
    FROM flats AS f
    INNER JOIN meter_readings AS m
        ON f.flat_id = m.flat_id
    GROUP BY f.flat_id, f.tower
),
-- CTE 2: Calculate the yearly electricity units used by each tower.
tower_totals AS (
    SELECT
        f.tower,
        SUM(m.units_kwh) AS tower_units
    FROM flats AS f
    INNER JOIN meter_readings AS m
        ON f.flat_id = m.flat_id
    GROUP BY f.tower
)
SELECT
    ft.flat_id,
    ft.tower,
    ft.total_units,
    ROUND(100.0 * ft.total_units / tt.tower_units, 1) AS flat_share_pct
FROM flat_totals AS ft
INNER JOIN tower_totals AS tt
    ON ft.tower = tt.tower
ORDER BY flat_share_pct DESC, ft.flat_id ASC
LIMIT 5;
