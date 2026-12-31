-- ============================================================
-- Kirana Store Database Setup
-- DBMS selected for this module: MySQL 8.0+
-- Fictional store: Shreeji Kirana Store
--
-- IMPORTANT: This script DROPS kirana_db and recreates it.
-- Back up any existing data before running.
-- ============================================================

-- 1. Rebuild database from scratch
DROP DATABASE IF EXISTS kirana_db;
CREATE DATABASE kirana_db;

-- Confirm database exists
SHOW DATABASES;

-- Switch to the new database
USE kirana_db;


-- ============================================================
-- 2. Suppliers table
-- ============================================================

-- Failed attempt 1: missing comma after supplier_name definition.
-- Run separately to observe the syntax error, then record the exact
-- message returned by your MySQL Workbench version below.
-- Exact MySQL error: [PASTE THE EXACT ERROR MESSAGE FROM WORKBENCH]
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(60) NOT NULL
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );

-- Failed attempt 2: misspelt VARCHAR as VARCHR.
-- Run separately to observe the syntax error, then record the exact
-- message returned by your MySQL Workbench version below.
-- Exact MySQL error: [PASTE THE EXACT ERROR MESSAGE FROM WORKBENCH]
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHR(60) NOT NULL,
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );

-- Working suppliers table
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(60) NOT NULL,
    city VARCHAR(40),
    credit_days INT,
    last_delivery_date DATE
);


-- ============================================================
-- 3. Products table
-- ============================================================

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30),
    unit_price DECIMAL(8,2),
    stock_qty INT,
    expiry_date DATE,
    supplier_id INT
);


-- ============================================================
-- 4. Verify database and table structure
-- ============================================================

SHOW TABLES;

DESCRIBE products;

-- Optional: inspect suppliers structure too
DESCRIBE suppliers;
