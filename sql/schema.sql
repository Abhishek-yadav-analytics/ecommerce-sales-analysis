-- PostgreSQL schema for the Project 2 synthetic order dataset.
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
