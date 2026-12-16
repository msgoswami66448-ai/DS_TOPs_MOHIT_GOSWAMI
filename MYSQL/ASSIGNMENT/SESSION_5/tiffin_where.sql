-- =======================================
--         Task 3
-- =======================================
SELECT *
FROM tiffin_orders
WHERE delivery_minutes > 45;
SELECT *
FROM tiffin_orders
WHERE meal_type = 'Jain'
AND price_inr <= 100;
SELECT *
FROM tiffin_orders
WHERE (area = 'Bopal' OR area = 'Satellite')
AND meal_type <> 'Veg';
-- =======================================
--         Task 4
-- =======================================

SELECT *
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-14'
AND price_inr BETWEEN 100 AND 180;
SELECT *
FROM tiffin_orders
WHERE area IN ('Bopal', 'Gota', 'Naroda')
AND meal_type IN ('Jain', 'Diet');
-- =======================================
--         Task 1
-- =======================================

SELECT *
FROM tiffin_orders
WHERE customer_name LIKE 'M%';
SELECT *
FROM tiffin_orders
WHERE customer_name LIKE '%Shah';
SELECT *
FROM tiffin_orders
WHERE customer_name LIKE 'M%Shah';