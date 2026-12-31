use tiffin_db;

DROP TABLE IF EXISTS tiffin_orders;

-- ============================================================
-- 							Task 1 
-- ============================================================
CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    price_inr DECIMAL(8,2) NOT NULL,
    order_date DATE NOT NULL,
    area VARCHAR(80) NOT NULL,
    meal_type VARCHAR(40) NOT NULL,
    delivery_minutes INT NOT NULL,
    rating TINYINT NOT NULL);

INSERT INTO tiffin_orders
(order_id, customer_name, price_inr, order_date, area, meal_type, delivery_minutes, rating)
VALUES
(1001, 'Aarav Shah',       120.00, '2026-12-01', 'Nikol',       'Gujarati', 35, 5),
(1002, 'Diya Patel',       150.00, '2026-12-02', 'Vastral',     'Punjabi',  42, 4),
(1003, 'Kabir Mehta',      180.00, '2026-12-03', 'Nikol',       'Jain',     28, 5),
(1004, 'Anaya Shah',       110.00, '2026-12-04', 'Navrangpura', 'Gujarati', 31, 5),
(1005, 'Vivaan Desai',     220.00, '2026-12-05', 'Shilaj',      'Punjabi',  50, 3),
(1006, 'Ira Joshi',        160.00, '2026-12-06', 'Vastral',     'Gujarati', 25, 5),
(1007, 'Reyansh Patel',    135.00, '2026-12-07', 'Naranpura',   'Jain',     39, 4),
(1008, 'Aadhya Shah',      250.00, '2026-12-08', 'Nikol',       'Punjabi',  45, 5),
(1009, 'Arjun Mehta',      190.00, '2026-12-09', 'Navrangpura', 'Jain',     22, 5),
(1010, 'Saanvi Trivedi',   175.00, '2026-12-10', 'Shilaj',      'Gujarati', 33, 4),
(1011, 'Atharv Shah',      300.00, '2026-12-11', 'Vastral',     'Punjabi',  55, 5),
(1012, 'Myra Patel',       145.00, '2026-12-12', 'Naranpura',   'Gujarati', 27, 5),
(1013, 'Krish Desai',      210.00, '2026-12-13', 'Nikol',       'Jain',     36, 4),
(1014, 'Pari Mehta',       125.00, '2026-12-14', 'Navrangpura', 'Punjabi',  30, 5),
(1015, 'Rudra Joshi',      275.00, '2026-12-15', 'Shilaj',      'Jain',     24, 5),
(1016, 'Kiara Shah',       155.00, '2026-12-16', 'Vastral',     'Gujarati', 41, 4),
(1017, 'Dev Patel',        185.00, '2026-12-17', 'Naranpura',   'Punjabi',  29, 5),
(1018, 'Sara Desai',       320.00, '2026-12-18', 'Nikol',       'Gujarati', 48, 3),
(1019, 'Yash Mehta',       140.00, '2026-12-19', 'Navrangpura', 'Jain',     20, 5),
(1020, 'Mira Joshi',       230.00, '2026-12-20', 'Shilaj',      'Punjabi',  37, 5),
(1021, 'Dhruv Shah',       165.00, '2026-12-21', 'Vastral',     'Jain',     26, 5),
(1022, 'Tara Patel',       205.00, '2026-12-22', 'Naranpura',   'Gujarati', 44, 4),
(1023, 'Neil Desai',       115.00, '2026-12-23', 'Nikol',       'Punjabi',  32, 5),
(1024, 'Riya Mehta',       260.00, '2026-12-24', 'Navrangpura', 'Gujarati', 23, 5),
(1025, 'Om Joshi',         195.00, '2026-12-25', 'Shilaj',      'Jain',     34, 4),
(1026, 'Avni Shah',        340.00, '2026-12-26', 'Vastral',     'Punjabi',  18, 5),
(1027, 'Ishaan Patel',     130.00, '2026-12-27', 'Naranpura',   'Jain',     38, 5),
(1028, 'Nisha Desai',      285.00, '2026-12-28', 'Nikol',       'Gujarati', 21, 4),
(1029, 'Advik Mehta',      225.00, '2026-12-29', 'Navrangpura', 'Punjabi',  40, 5),
(1030, 'Siya Joshi',      170.00, '2026-12-30', 'Shilaj',      'Gujarati', 26, 5);

-- 1A. Orders sorted by price: lowest to highest.
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr ASC;

-- 1B. Orders sorted by price: highest to lowest.
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC;

-- 1C. Orders sorted by order date: newest to oldest.
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY order_date DESC;

-- ============================================================
-- 							Task 2
-- ============================================================
select area ,meal_type ,delivery_minutes from tiffin_orders
 order by area asc ,meal_type asc,delivery_minutes desc;
-- ============================================================
-- 							Task 3
-- ============================================================ 
-- 3A. Ten most expensive orders.
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC
LIMIT 10;
-- Result price range: lowest = 220.00; highest = 340.00.

-- 3B. Five fastest deliveries among 5-star orders.
SELECT order_id, customer_name, delivery_minutes, rating
FROM tiffin_orders
WHERE rating = 5
ORDER BY delivery_minutes ASC
LIMIT 5;
-- Result delivery-time range: lowest = 18; highest = 25 minutes.

-- 3C. Five most recent orders.
SELECT order_id, customer_name, order_date
FROM tiffin_orders
ORDER BY order_date DESC
LIMIT 5;
-- Result date range: oldest = 2026-12-26; newest = 2026-12-30.
-- ============================================================
-- 							Task 4
-- ============================================================
-- 4. Stable leaderboard: price descending, order_id ascending breaks ties.
SELECT order_id, customer_name, price_inr AS top_price_inr
FROM tiffin_orders
ORDER BY price_inr DESC, order_id ASC
LIMIT 10;
-- Run the leaderboard query twice. Expected order_id values:
-- 1026, 1018, 1011, 1028, 1015, 1024, 1008, 1020, 1029, 1005

