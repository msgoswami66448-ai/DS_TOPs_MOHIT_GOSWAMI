CREATE DATABASE tiffin_service;

USE tiffin_service;

CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    meal_type VARCHAR(50),
    quantity INT,
    price_inr DECIMAL(10,2),
    delivery_minutes INT,
    rating INT,
    order_date DATE
);
INSERT INTO tiffin_orders VALUES
(1, 'Rahul', 'Jain', 2, 120, 35, 5, '2026-02-01'),
(2, 'Amit', 'Gujarati', 1, 100, 45, 4, '2026-02-02'),
(3, 'Priya', 'Jain', 3, 120, 65, 3, '2026-02-03'),
(4, 'Neha', 'Punjabi', 2, 150, 50, 5, '2026-02-04'),
(5, 'Karan', 'Jain', 1, 120, 70, 4, '2026-02-05'),
(6, 'Meera', 'Gujarati', 2, 100, 30, 5, '2026-02-06'),
(7, 'Rohan', 'Jain', 2, 120, 55, 4, '2026-02-07'),
(8, 'Pooja', 'Punjabi', 1, 150, 75, 2, '2026-02-08'),
(9, 'Vishal', 'Jain', 3, 120, 40, 5, '2026-02-10'),
(10, 'Anjali', 'Gujarati', 2, 100, 80, 3, '2026-02-12'),
(11, 'Harsh', 'Jain', 1, 120, 65, 4, '2026-02-14'),
(12, 'Sneha', 'Punjabi', 2, 150, 25, 5, '2026-02-15'),
(13, 'Dev', 'Jain', 2, 120, 90, 2, '2026-02-18'),
(14, 'Nisha', 'Gujarati', 1, 100, 40, 4, '2026-02-20'),
(15, 'Yash', 'Jain', 3, 120, 50, 5, '2026-02-22'),
(16, 'Isha', 'Punjabi', 2, 150, 70, 4, '2026-03-01'),
(17, 'Manav', 'Jain', 1, 120, 35, 5, '2026-03-05'),
(18, 'Riya', 'Gujarati', 3, 100, 85, 3, '2026-01-15'),
(19, 'Jay', 'Jain', 2, 120, 45, 4, '2026-01-20'),
(20, 'Diya', 'Punjabi', 1, 150, 60, 5, '2026-03-10'),
(21, 'Krish', 'Jain', 2, 120, 75, 3, '2026-02-25');
select * from tiffin_orders;


-- ==========================================
-- TASK 3: UPDATE LATE ORDERS
-- ==========================================

-- First preview the records before UPDATE

SELECT order_id, delivery_minutes, rating
FROM tiffin_orders
WHERE delivery_minutes > 60;


-- Update ratings for late orders

UPDATE tiffin_orders
SET rating = NULL
WHERE delivery_minutes > 60;


-- Count total and rated orders

/*
Total Orders: Paste actual result
Rated Orders: Paste actual result
*/

SELECT
    COUNT(*) AS total_orders,
    COUNT(rating) AS rated_orders
FROM tiffin_orders;


-- ==========================================
-- TASK 4: OVERALL BUSINESS KPIs
-- ==========================================

/*
Result:
Revenue: Paste actual result
Average Price: Paste actual result
Fastest Delivery: Paste actual result
Slowest Delivery: Paste actual result
*/

SELECT
    SUM(quantity * price_inr) AS revenue_inr,
    ROUND(AVG(price_inr), 2) AS avg_price_inr,
    MIN(delivery_minutes) AS fastest_min,
    MAX(delivery_minutes) AS slowest_min
FROM tiffin_orders;


-- ==========================================
-- TASK 1: NULL HANDLING
-- ==========================================

/*
Average Rating: Paste actual result
Average Rating (NULL as zero): Paste actual result
Unrated Orders: Paste actual result

Verification:
Total Orders - Rated Orders = Unrated Orders
*/

SELECT
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(COALESCE(rating, 0)), 2)
        AS avg_rating_null_as_zero,
    COUNT(*) - COUNT(rating) AS unrated_orders
FROM tiffin_orders;


-- ==========================================
-- TASK 2: FEBRUARY 2026 JAIN MEALS REPORT
-- ==========================================

/*
Business Report:
Total Orders: Paste actual result
Revenue: Paste actual result
Average Rating: Paste actual result
Slowest Delivery: Paste actual result
*/

SELECT
    COUNT(*) AS total_orders,
    SUM(quantity * price_inr) AS revenue_inr,
    ROUND(AVG(rating), 2) AS avg_rating,
    MAX(delivery_minutes) AS slowest_delivery_min
FROM tiffin_orders
WHERE meal_type = 'Jain'
AND order_date BETWEEN '2026-02-01' AND '2026-02-28';
