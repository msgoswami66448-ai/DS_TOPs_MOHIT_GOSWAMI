

DROP TABLE IF EXISTS tiffin_orders;

CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    price_inr DECIMAL(8,2) NOT NULL,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    area VARCHAR(80) NOT NULL,
    meal_type VARCHAR(40) NOT NULL,
    delivery_minutes INT NOT NULL,
    rating INT NOT NULL
);

INSERT INTO tiffin_orders
(order_id, customer_name, price_inr, quantity, order_date, area, meal_type, delivery_minutes, rating)
VALUES
(2001, 'Aarav Shah', 105.00, 2, '2026-02-01', 'Bopal', 'Gujarati', 32, 5),
(2002, 'Diya Patel', 125.00, 1, '2026-02-02', 'Bopal', 'Punjabi', 38, 5),
(2003, 'Kabir Mehta', 105.00, 3, '2026-02-03', 'Bopal', 'Gujarati', 41, 4),
(2004, 'Anaya Shah', 125.00, 2, '2026-02-04', 'Bopal', 'Punjabi', 35, 5),
(2005, 'Vivaan Desai', 105.00, 1, '2026-02-05', 'Bopal', 'Gujarati', 39, 5),
(2006, 'Ira Joshi', 115.00, 2, '2026-02-02', 'Gota', 'Gujarati', 42, 4),
(2007, 'Reyansh Patel', 135.00, 3, '2026-02-03', 'Gota', 'Punjabi', 46, 4),
(2008, 'Aadhya Shah', 115.00, 2, '2026-02-04', 'Gota', 'Gujarati', 44, 4),
(2009, 'Arjun Mehta', 135.00, 1, '2026-02-05', 'Gota', 'Punjabi', 48, 3),
(2010, 'Saanvi Trivedi', 115.00, 2, '2026-02-06', 'Gota', 'Gujarati', 41, 4),
(2011, 'Atharv Shah', 125.00, 1, '2026-02-03', 'Maninagar', 'Gujarati', 30, 5),
(2012, 'Myra Patel', 145.00, 2, '2026-02-04', 'Maninagar', 'Punjabi', 34, 5),
(2013, 'Krish Desai', 125.00, 2, '2026-02-05', 'Maninagar', 'Gujarati', 36, 5),
(2014, 'Pari Mehta', 145.00, 3, '2026-02-06', 'Maninagar', 'Punjabi', 32, 5),
(2015, 'Rudra Joshi', 125.00, 1, '2026-02-07', 'Maninagar', 'Gujarati', 38, 5),
(2016, 'Kiara Shah', 135.00, 2, '2026-02-01', 'Naranpura', 'Gujarati', 43, 4),
(2017, 'Dev Patel', 155.00, 2, '2026-02-02', 'Naranpura', 'Punjabi', 45, 4),
(2018, 'Sara Desai', 135.00, 3, '2026-02-03', 'Naranpura', 'Gujarati', 47, 4),
(2019, 'Yash Mehta', 155.00, 1, '2026-02-04', 'Naranpura', 'Punjabi', 42, 4),
(2020, 'Mira Joshi', 135.00, 2, '2026-02-05', 'Naranpura', 'Gujarati', 46, 4),
(2021, 'Dhruv Shah', 145.00, 3, '2026-02-02', 'Nikol', 'Gujarati', 48, 3),
(2022, 'Tara Patel', 165.00, 2, '2026-02-03', 'Nikol', 'Punjabi', 52, 3),
(2023, 'Neil Desai', 145.00, 2, '2026-02-04', 'Nikol', 'Gujarati', 45, 4),
(2024, 'Riya Mehta', 165.00, 3, '2026-02-05', 'Nikol', 'Punjabi', 50, 3),
(2025, 'Om Joshi', 145.00, 2, '2026-02-06', 'Nikol', 'Gujarati', 47, 4),
(2026, 'Avni Shah', 155.00, 1, '2026-02-03', 'Navrangpura', 'Gujarati', 28, 5),
(2027, 'Ishaan Patel', 175.00, 2, '2026-02-04', 'Navrangpura', 'Punjabi', 35, 5),
(2028, 'Nisha Desai', 155.00, 1, '2026-02-05', 'Navrangpura', 'Gujarati', 31, 5),
(2029, 'Advik Mehta', 175.00, 2, '2026-02-06', 'Navrangpura', 'Punjabi', 37, 5),
(2030, 'Siya Joshi', 155.00, 3, '2026-02-07', 'Navrangpura', 'Gujarati', 33, 5),
(2031, 'Ayan Shah', 165.00, 2, '2026-02-01', 'Shilaj', 'Gujarati', 44, 4),
(2032, 'Mahi Patel', 185.00, 3, '2026-02-02', 'Shilaj', 'Punjabi', 49, 3),
(2033, 'Rohan Mehta', 165.00, 2, '2026-02-03', 'Shilaj', 'Gujarati', 46, 4),
(2034, 'Jiya Desai', 185.00, 2, '2026-02-04', 'Shilaj', 'Punjabi', 51, 3),
(2035, 'Veer Joshi', 165.00, 1, '2026-02-05', 'Shilaj', 'Gujarati', 43, 4),
(2036, 'Asha Shah', 175.00, 1, '2026-02-02', 'Vastral', 'Gujarati', 29, 5),
(2037, 'Kian Patel', 195.00, 2, '2026-02-03', 'Vastral', 'Punjabi', 33, 5),
(2038, 'Riva Mehta', 175.00, 3, '2026-02-04', 'Vastral', 'Gujarati', 36, 5),
(2039, 'Arnav Desai', 195.00, 1, '2026-02-05', 'Vastral', 'Punjabi', 31, 5),
(2040, 'Tia Joshi', 175.00, 2, '2026-02-06', 'Vastral', 'Gujarati', 34, 5);

-- TASK 1: One summary row per area.
-- COUNT(*) counts orders; revenue is quantity multiplied by unit price.
SELECT
    area,
    COUNT(*) AS orders,
    SUM(quantity * price_inr) AS revenue_inr,
    ROUND(AVG(rating), 2) AS avg_rating
FROM tiffin_orders
GROUP BY area
ORDER BY revenue_inr DESC;
-- Expected: exactly 8 rows (one for each distinct area).

-- TASK 2: Summary by area and meal type.
SELECT area,meal_type,COUNT(*) AS orders,SUM(quantity) AS total_quantity,ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area, meal_type
ORDER BY area ASC, meal_type ASC;
-- Expected row count: 16 (8 areas x 2 meal types).

-- TASK 3: HAVING filters groups after aggregation.
-- Final thresholds: at least 5 orders and average delivery above 40 minutes.
SELECT area,COUNT(*) AS orders,ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area
HAVING COUNT(*) >= 5 AND AVG(delivery_minutes) > 40
ORDER BY avg_delivery_minutes DESC;
-- Expected matching areas: Nikol, Shilaj, Naranpura, Gota (4 areas).

-- TASK 4: February 2026 area report.
-- WHERE filters individual orders before GROUP BY; HAVING filters area totals.
-- Report name: february_area_report
SELECT area,COUNT(*) AS orders,SUM(quantity * price_inr) AS revenue_inr
FROM tiffin_orders
WHERE order_date >= '2026-02-01'AND order_date <  '2026-03-01'
GROUP BY area
HAVING SUM(quantity * price_inr) > 1500
ORDER BY revenue_inr DESC;
-- Final revenue threshold: above INR 1500.
-- Expected matching areas: Nikol, Shilaj, Vastral (3 areas).
