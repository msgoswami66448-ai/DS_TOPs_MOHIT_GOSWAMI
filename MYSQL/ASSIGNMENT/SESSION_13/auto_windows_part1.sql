USE auto_db;

-- TASK 2: 20 most expensive trips, compared with the average fare of all 900 trips.
-- The window average is calculated before ORDER BY and LIMIT are applied.
SELECT trip_id,distance_km,fare_inr,ROUND(AVG(fare_inr) OVER (), 2) AS avg_fare_all,ROUND(fare_inr - AVG(fare_inr) OVER (), 2) AS diff_from_avg
FROM trips
ORDER BY fare_inr DESC, trip_id ASC
LIMIT 20;

-- TASK 3: Compare ROW_NUMBER, RANK and DENSE_RANK for longest trips.
SELECT
    trip_id,
    distance_km,
    ROW_NUMBER() OVER (ORDER BY distance_km DESC, trip_id ASC) AS row_num,RANK() OVER (ORDER BY distance_km DESC) AS rnk,DENSE_RANK() OVER (ORDER BY distance_km DESC) AS dense_rnk
FROM trips
ORDER BY distance_km DESC, trip_id ASC
LIMIT 15;

-- TASK 4: Top 3 earning drivers within each city.
WITH driver_totals AS (
    SELECT
        d.driver_id,
        d.driver_name,
        d.city,
        SUM(t.fare_inr) AS total_fare
    FROM drivers AS d
    INNER JOIN trips AS t
        ON d.driver_id = t.driver_id
    GROUP BY d.driver_id, d.driver_name, d.city
),
ranked_drivers AS (
    SELECT
        driver_id,
        driver_name,
        city,
        total_fare,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY total_fare DESC, driver_id ASC
        ) AS city_row_num
    FROM driver_totals
)
SELECT
    driver_id,
    driver_name,
    city,
    total_fare,
    city_row_num
FROM ranked_drivers
WHERE city_row_num BETWEEN 1 AND 3
ORDER BY city ASC, city_row_num ASC;
-- Expected row count: 12 (4 cities x 3 drivers).
