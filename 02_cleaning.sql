-- 02_cleaning.sql
-- Data quality checks and helper columns (MySQL)

USE retail_db;

-- 1. Data quality checks
-- Row count and duplicates (both should be 10000)
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT row_id) AS unique_rows FROM orders;

-- Date range
SELECT MIN(order_date) AS first_order, MAX(order_date) AS last_order FROM orders;

-- Orders shipped before they were placed (should be 0)
SELECT COUNT(*) AS bad_dates FROM orders WHERE ship_date < order_date;

-- Missing values in key columns (should be 0)
SELECT COUNT(*) AS missing_values FROM orders
WHERE sales IS NULL OR profit IS NULL OR order_date IS NULL
   OR region IS NULL OR category IS NULL;

-- Extra spaces in text columns (should be 0)
SELECT COUNT(*) AS untrimmed FROM orders
WHERE region <> TRIM(region) OR category <> TRIM(category)
   OR sub_category <> TRIM(sub_category);

-- 2. Check category values
SELECT DISTINCT region FROM orders;
SELECT DISTINCT category FROM orders;
SELECT DISTINCT ship_mode FROM orders;
SELECT DISTINCT discount FROM orders ORDER BY discount;

-- 3. Allow UPDATE without a key in the WHERE clause
SET SQL_SAFE_UPDATES = 0;

-- 4. Add helper columns (run once only)
ALTER TABLE orders
  ADD COLUMN delivery_days INT,
  ADD COLUMN discount_band VARCHAR(10),
  ADD COLUMN order_year INT,
  ADD COLUMN order_month INT,
  ADD COLUMN order_quarter INT;

UPDATE orders SET
  delivery_days = DATEDIFF(ship_date, order_date),
  order_year = YEAR(order_date),
  order_month = MONTH(order_date),
  order_quarter = QUARTER(order_date),
  discount_band = CASE
      WHEN discount = 0 THEN '0%'
      WHEN discount <= 0.2 THEN '1-20%'
      ELSE '30%+' END;

-- 5. Verify the new columns
SELECT order_date, ship_date, delivery_days, discount, discount_band,
       order_year, order_month, order_quarter
FROM orders LIMIT 10;

SELECT discount_band, COUNT(*) AS orders_count FROM orders GROUP BY discount_band;

SELECT MIN(delivery_days), MAX(delivery_days) FROM orders;
