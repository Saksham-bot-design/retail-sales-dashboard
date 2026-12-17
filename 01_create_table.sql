-- 01_create_table.sql
-- Creates the database and the orders table (MySQL)

CREATE DATABASE IF NOT EXISTS retail_db;
USE retail_db;

CREATE TABLE orders (
  row_id INT,
  order_id VARCHAR(20),
  order_date DATE,
  ship_date DATE,
  ship_mode VARCHAR(20),
  customer_id VARCHAR(10),
  customer_name VARCHAR(50),
  segment VARCHAR(20),
  country VARCHAR(20),
  city VARCHAR(30),
  state VARCHAR(30),
  region VARCHAR(15),
  category VARCHAR(20),
  sub_category VARCHAR(20),
  product_name VARCHAR(50),
  sales NUMERIC(12,2),
  quantity INT,
  discount NUMERIC(3,2),
  profit NUMERIC(12,2)
);
