-- ============================================================
-- Shreeji Kirana Store - Sample Data and Diwali Preparation
-- MySQL 8.0+
-- Prerequisite: run kirana_setup.sql first.
-- ============================================================

USE kirana_db;

-- ------------------------------------------------------------
-- Task 2: Insert six suppliers (six rows, one multi-row INSERT)
-- Five different cities; delivery dates are in 2026.
-- ------------------------------------------------------------
INSERT INTO suppliers
    (supplier_id, supplier_name, city, credit_days, last_delivery_date)
VALUES
    (1, 'Gujarat Food Distributors', 'Ahmedabad', 15, '2026-01-12'),
    (2, 'Shree Wholesale Mart', 'Surat', 30, '2026-02-08'),
    (3, 'Western Grocery Supply', 'Vadodara', 21, '2026-03-14'),
    (4, 'Fresh Basket Traders', 'Rajkot', 0, '2026-04-05'),
    (5, 'National Oil Agency', 'Gandhinagar', 45, '2026-05-19'),
    (6, 'Prime Daily Needs', 'Ahmedabad', 10, '2026-06-11');

SELECT COUNT(*) AS supplier_count FROM suppliers;
-- Expected: 6


-- ------------------------------------------------------------
-- Task 1: First product inserted separately with explicit columns
-- This is one of the four products with an expired date.
-- ------------------------------------------------------------
INSERT INTO products
    (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
    (1, 'Sunrise Refined Oil 1L', 'Oils', 145.00, 80, '2025-11-30', 5);


-- Add the remaining 24 products in ONE multi-row INSERT.
-- Exactly three more products below have expiry dates before 2026-01-01.
INSERT INTO products
    (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
    (2,  'Fortune Mustard Oil 1L',       'Oils',       175.00, 65,  '2025-12-15', 5),
    (3,  'Groundnut Oil 1L',             'Oils',       210.00, 40,  '2025-10-20', 5),
    (4,  'Coconut Oil 500ml',            'Oils',       190.00, 35,  '2026-09-18', 5),
    (5,  'Basmati Rice 1kg',             'Grains',      95.00, 120, '2026-08-10', 1),
    (6,  'Wheat Flour 5kg',              'Grains',     220.00, 90,  '2026-11-25', 1),
    (7,  'Toor Dal 1kg',                 'Pulses',     160.00, 75,  '2025-09-12', 2),
    (8,  'Moong Dal 1kg',                'Pulses',     145.00, 0,   '2026-09-30', 2),
    (9,  'Chana Dal 1kg',                'Pulses',     110.00, 55,  '2026-10-15', 2),
    (10, 'Sugar 1kg',                    'Essentials',  48.00, 200, '2027-01-31', 3),
    (11, 'Iodized Salt 1kg',             'Essentials',  22.00, 150, '2027-03-15', 3),
    (12, 'Tea 250g',                     'Beverages',  135.00, 45,  '2026-12-10', 4),
    (13, 'Instant Coffee 100g',          'Beverages',  185.00, 30,  '2026-10-05', 4),
    (14, 'Lemon Drink 1L',               'Beverages',   85.00, 0,   '2026-06-30', 4),
    (15, 'Bath Soap 4 Pack',             'Personal Care', 120.00, 70, '2027-02-28', 6),
    (16, 'Shampoo 180ml',                'Personal Care', 155.00, 50, '2026-12-20', 6),
    (17, 'Toothpaste 150g',              'Personal Care',  95.00, 100, '2027-04-10', 6),
    (18, 'Dishwash Bar',                 'Home Care',     35.00, 0, '2027-01-20', 3),
    (19, 'Laundry Detergent 1kg',        'Home Care',    175.00, 85, '2027-05-15', 3),
    (20, 'Floor Cleaner 1L',             'Home Care',    145.00, 60, '2026-11-18', 3),
    (21, 'Biscuits Family Pack',         'Snacks',        30.00, 140, '2026-09-10', 2),
    (22, 'Roasted Peanuts 200g',         'Snacks',        75.00, 90, '2026-08-22', 2),
    (23, 'Papad 200g',                   'Snacks',        65.00, 110, '2026-12-01', 1),
    (24, 'Mixed Fruit Jam 500g',         'Essentials',   195.00, 25, '2026-07-25', 4),
    (25, 'Spice Mix Combo',              'Spices',       250.00, 40, '2027-01-12', 1);

SELECT COUNT(*) AS product_count FROM products;
-- Expected before delete: 25


-- ------------------------------------------------------------
-- Task 3: Diwali updates
-- IMPORTANT: Each SELECT preview uses the same WHERE as its UPDATE.
-- ------------------------------------------------------------

-- 3A. Preview Oils rows before increasing their prices by 8%.
SELECT product_id, product_name, category, unit_price
FROM products
WHERE category = 'Oils';

UPDATE products
SET unit_price = unit_price * 1.08
WHERE category = 'Oils';


-- 3B. Preview products with zero stock before setting stock to 100.
SELECT product_id, product_name, stock_qty
FROM products
WHERE stock_qty = 0;

UPDATE products
SET stock_qty = 100
WHERE stock_qty = 0;


-- 3C. Preview the supplier row before changing its city.
SELECT supplier_id, supplier_name, city
FROM suppliers
WHERE supplier_id = 3;

UPDATE suppliers
SET city = 'Anand'
WHERE supplier_id = 3;


-- ------------------------------------------------------------
-- Task 4: Delete exactly four expired products
-- First SELECT must return exactly 4 rows.
-- ------------------------------------------------------------
SELECT product_id, product_name, expiry_date
FROM products
WHERE product_id > 0
  AND expiry_date < '2026-01-01'
ORDER BY product_id;

DELETE FROM products
WHERE product_id > 0
  AND expiry_date < '2026-01-01';

SELECT COUNT(*) AS product_count_after_delete
FROM products;
-- Expected after delete: 21
