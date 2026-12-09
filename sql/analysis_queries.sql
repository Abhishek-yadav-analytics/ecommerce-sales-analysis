-- PostgreSQL setup for the synthetic e-commerce dataset
-- Create the table, then import ecommerce-sales-analysis/data/orders.csv.
-- In psql, run: \copy ecommerce_orders FROM 'orders.csv' WITH (FORMAT csv, HEADER true)
CREATE TABLE IF NOT EXISTS ecommerce_orders (
    order_id VARCHAR(12) PRIMARY KEY,
    order_date DATE NOT NULL,
    category VARCHAR(40) NOT NULL,
    subcategory VARCHAR(50) NOT NULL,
    product VARCHAR(60) NOT NULL,
    region VARCHAR(20) NOT NULL,
    city VARCHAR(40) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_inr NUMERIC(12,2) NOT NULL,
    discount_pct NUMERIC(5,2) NOT NULL,
    sales_inr NUMERIC(14,2) NOT NULL,
    cost_inr NUMERIC(14,2) NOT NULL,
    profit_inr NUMERIC(14,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    customer_segment VARCHAR(20) NOT NULL
);

-- E-commerce Sales Analysis | PostgreSQL
-- Dataset: 500 synthetic order-line records. Values are for learning only.
-- Import data/orders.csv into a table named ecommerce_orders before running.

-- 1. Overall business KPIs
SELECT COUNT(DISTINCT order_id) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(sales_inr),2) AS total_sales_inr,
       ROUND(SUM(profit_inr),2) AS total_profit_inr,
       ROUND(SUM(sales_inr)/COUNT(DISTINCT order_id),2) AS average_order_value_inr,
       ROUND(100.0*SUM(profit_inr)/NULLIF(SUM(sales_inr),0),2) AS profit_margin_pct
FROM ecommerce_orders;

-- 2. Monthly sales and profit trend
SELECT DATE_TRUNC('month', order_date)::date AS month,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(SUM(profit_inr),2) AS profit_inr,
       COUNT(DISTINCT order_id) AS orders
FROM ecommerce_orders GROUP BY 1 ORDER BY 1;

-- 3. Category performance
SELECT category, COUNT(DISTINCT order_id) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(SUM(profit_inr),2) AS profit_inr,
       ROUND(100.0*SUM(profit_inr)/NULLIF(SUM(sales_inr),0),2) AS margin_pct
FROM ecommerce_orders GROUP BY category ORDER BY sales_inr DESC;

-- 4. Region performance
SELECT region, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(SUM(profit_inr),2) AS profit_inr
FROM ecommerce_orders GROUP BY region ORDER BY sales_inr DESC;

-- 5. Top 10 products by sales
SELECT product, category, SUM(quantity) AS units_sold,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(SUM(profit_inr),2) AS profit_inr
FROM ecommerce_orders GROUP BY product, category
ORDER BY sales_inr DESC LIMIT 10;

-- 6. Customer segment analysis
SELECT customer_segment, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(SUM(sales_inr)/COUNT(DISTINCT order_id),2) AS average_order_value_inr
FROM ecommerce_orders GROUP BY customer_segment ORDER BY sales_inr DESC;

-- 7. Discount impact
SELECT discount_pct, COUNT(*) AS order_lines,
       ROUND(AVG(profit_inr),2) AS avg_profit_per_line,
       ROUND(SUM(sales_inr),2) AS sales_inr,
       ROUND(100.0*SUM(profit_inr)/NULLIF(SUM(sales_inr),0),2) AS margin_pct
FROM ecommerce_orders GROUP BY discount_pct ORDER BY discount_pct;

-- 8. Payment method mix
SELECT payment_method, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales_inr),2) AS sales_inr
FROM ecommerce_orders GROUP BY payment_method ORDER BY orders DESC;
