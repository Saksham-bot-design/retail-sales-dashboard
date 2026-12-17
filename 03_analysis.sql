-- 03_analysis.sql
-- Business analysis queries (MySQL 8.0)

USE retail_db;

-- Q1. Overall KPIs
SELECT ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(AVG(delivery_days),1) AS avg_delivery_days
FROM orders;

-- Q2. Yearly trend
SELECT order_year,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY order_year
ORDER BY order_year;

-- Q2b. Year-over-year growth
SELECT order_year, ROUND(SUM(sales),2) AS sales,
       ROUND((SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY order_year))
             / LAG(SUM(sales)) OVER (ORDER BY order_year) * 100, 2) AS yoy_growth_pct
FROM orders
GROUP BY order_year;

-- Q3. Seasonality (sales by month)
SELECT order_month,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY order_month
ORDER BY order_month;

-- Q4. Region and state performance
SELECT region,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY region
ORDER BY profit DESC;

SELECT state,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY state
ORDER BY profit DESC;

-- Q5. Category and sub-category profitability
SELECT category,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY category
ORDER BY profit DESC;

SELECT category, sub_category,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY category, sub_category
ORDER BY profit ASC;

-- Q6. Discount impact on profit
SELECT discount,
       COUNT(*) AS order_lines,
       ROUND(AVG(profit),2) AS avg_profit,
       ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY discount
ORDER BY discount;

SELECT discount_band,
       COUNT(*) AS order_lines,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY discount_band;

-- Q7. Profit lost on loss-making order lines
SELECT ROUND(SUM(profit),2) AS total_loss_from_loss_making_lines
FROM orders
WHERE profit < 0;

SELECT discount_band, ROUND(SUM(profit),2) AS loss
FROM orders
WHERE profit < 0
GROUP BY discount_band;

-- Q8. Top 10 customers by sales
SELECT customer_name,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY customer_name
ORDER BY sales DESC
LIMIT 10;

-- Q8b. Share of revenue from the top 10% of customers
SELECT ROUND(SUM(sales),2) AS top_10pct_sales,
       ROUND(SUM(sales)/(SELECT SUM(sales) FROM orders)*100,2) AS share_pct
FROM (
  SELECT customer_id, SUM(sales) AS sales,
         NTILE(10) OVER (ORDER BY SUM(sales) DESC) AS decile
  FROM orders
  GROUP BY customer_id
) t
WHERE decile = 1;

-- Q9. Segment and shipping
SELECT segment, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY segment;

SELECT ship_mode, COUNT(*) AS order_lines, ROUND(AVG(delivery_days),1) AS avg_days
FROM orders
GROUP BY ship_mode
ORDER BY avg_days;

-- Q10. Top and bottom 5 products by profit
SELECT product_name, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY product_name ORDER BY profit DESC LIMIT 5;

SELECT product_name, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY product_name ORDER BY profit ASC LIMIT 5;

-- Follow-up 1: Are Tables / Bookcases / Supplies unprofitable even without discounts?
SELECT sub_category, discount_band,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
WHERE sub_category IN ('Tables','Bookcases','Supplies')
GROUP BY sub_category, discount_band
ORDER BY sub_category, discount_band;

-- Follow-up 2: Does heavier discounting explain the weak November margin?
SELECT order_month,
       ROUND(AVG(discount)*100,1) AS avg_discount_pct,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY order_month
ORDER BY order_month;
