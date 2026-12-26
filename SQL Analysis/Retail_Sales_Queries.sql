CREATE TABLE retail_sales (
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(5),
    region VARCHAR(50),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(100),
    product_name VARCHAR(200),
    sales NUMERIC(14,2),
    unit_price NUMERIC(14,2),
    unit_cost NUMERIC(14,2),
    quantity INTEGER,
    discount NUMERIC(8,4),
    profit NUMERIC(14,2),
    total_cost NUMERIC(14,2),
    profit_margin_pct NUMERIC(10,4)
);

-- Query 1 : Display all sales records
SELECT *
FROM retail_sales;

-- Query 2 : Display product names and categories
SELECT product_name, category
FROM retail_sales;

-- Query 3 : Display unique product categories
SELECT DISTINCT category
FROM retail_sales;

-- Query 4: Display Unique Regions
SELECT DISTINCT region
FROM retail_sales;

-- Query 5: Display Transactions from a Selected Region
SELECT *
FROM retail_sales
WHERE region = 'West';

-- Query 6: Display Transactions with Sales Above 500
SELECT *
FROM retail_sales
WHERE sales > 500;

-- Query 7: Arrange Sales from Highest to Lowest
SELECT *
FROM retail_sales
ORDER BY sales DESC;

-- Query 8: Arrange Sales from Lowest to Highest
SELECT *
FROM retail_sales
ORDER BY sales ASC;

-- Query 9: Count Total Transactions
SELECT COUNT(DISTINCT order_id) AS total_transactions
FROM retail_sales;

-- Query 10: Calculate Total Sales
SELECT SUM(sales) AS total_sales
FROM retail_sales;

-- Query 11: Calculate Total Profit
SELECT SUM(profit) AS total_profit
FROM retail_sales;

-- Query 12: Calculate Average Transaction Sales
SELECT AVG(order_total) AS average_transaction_sales
FROM (
    SELECT order_id, SUM(sales) AS order_total
    FROM retail_sales
    GROUP BY order_id
) AS order_sales;

-- Query 13: Find Highest Transaction Sales
SELECT MAX(order_total) AS highest_transaction_sales
FROM (
    SELECT order_id, SUM(sales) AS order_total
    FROM retail_sales
    GROUP BY order_id
) AS order_sales;

-- Query 14: Find Lowest Transaction Sales
SELECT MIN(order_total) AS lowest_transaction_sales
FROM (
    SELECT order_id, SUM(sales) AS order_total
    FROM retail_sales
    GROUP BY order_id
) AS order_sales;

-- Query 15: Calculate Category-wise Total Sales
SELECT category, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

-- Query 16: Calculate Region-wise Total Sales
SELECT region, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- Query 17: Calculate Product-wise Quantity Sold
SELECT product_name, SUM(quantity) AS total_quantity_sold
FROM retail_sales
GROUP BY product_name
ORDER BY total_quantity_sold DESC;

-- Query 18: Calculate Category-wise Profit
SELECT category, SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- Query 19: Calculate Region-wise Transaction Count
SELECT region, COUNT(DISTINCT order_id) AS total_transactions
FROM retail_sales
GROUP BY region
ORDER BY total_transactions DESC;

-- Query 20: Identify Highest-Selling Product by Total Sales
SELECT product_name, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 1;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_transactions,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales;


-- Three business observations
-- 1. Category performance: Technology generated the highest sales (71,188.40),
-- while Office Supplies generated the highest profit (9,831.49).
-- Furniture generated the lowest total profit among the three categories.

-- 2. Regional performance: East generated the highest sales (57,294.30),
-- but West had the highest transaction count (212).
-- South had both the lowest sales (32,574.17) 
-- and the lowest transaction count (104).

-- 3. Product performance: Lexmark MX611dhe Monochrome Laser Printer generated
-- the highest product sales (8,159.95).
-- Staples had the highest quantity sold (23).
-- These are different measures of product performance.
