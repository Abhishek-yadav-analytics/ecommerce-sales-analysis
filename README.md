# E-commerce Sales Analysis (Project 2)

## Project overview
A beginner-friendly retail analytics case study using SQL and Python to examine order volume, sales, profit, category mix, geography, customer segments, payment methods and discount patterns.

**Dataset notice:** All 500 order records are synthetic and generated for portfolio practice. They do not represent a real retailer, customer or transaction.

## Business questions
- What are total sales, profit, order count, units sold and average order value?
- Which product categories and regions contribute most to sales and profit?
- How do sales and profit change month by month?
- Which products generate the highest sales?
- How do customer segments and payment methods compare?
- How do discount levels relate to profit margin?

## Dataset
File: [data/orders.csv](data/orders.csv)  
Rows: 500 records (one row per unique order)  
Date range: 1 January 2025 to 31 December 2025  
Currency: INR

| Column | Meaning |
|---|---|
| order_id | Unique order identifier |
| order_date | Order date |
| category / subcategory / product | Product hierarchy |
| region / city | Customer shipping geography |
| quantity | Units in the order line |
| unit_price_inr | Unit selling price before discount |
| discount_pct | Discount percentage |
| sales_inr | Net sales after discount |
| cost_inr | Estimated product cost |
| profit_inr | Sales less estimated cost |
| payment_method | Payment type |
| customer_segment | New, Returning or Loyalty |

## Headline results
Calculated from the supplied synthetic dataset:

| KPI | Result |
|---|---:|
| Orders | 500 |
| Units sold | 1,255 |
| Net sales | ₹83,04,444 |
| Estimated profit | ₹30,05,221 |
| Average order value | ₹16,609 |
| Profit margin | 36.19% |

## Top-level findings
- Highest sales category: **Electronics** (₹55,50,814).
- Highest sales region: **South** (₹24,35,981).
- Highest sales customer segment: **Loyalty** (₹31,33,488).
- Profit is calculated as net sales less an estimated synthetic cost; it is not audited financial data.

## Tools and workflow
1. Inspect and validate the CSV using Excel or Python.
2. Import the CSV into PostgreSQL as `ecommerce_orders`.
3. Run [sql/analysis_queries.sql](sql/analysis_queries.sql) to answer the business questions.
4. Run [python/analysis.py](python/analysis.py) to reproduce the headline metrics and grouped summaries.
5. Build a dashboard with KPI cards, monthly trend, sales by category, profit by region, top products and slicers.

## Suggested Power BI dashboard
- KPI cards: Net Sales, Profit, Orders, Average Order Value, Profit Margin.
- Line chart: monthly sales and profit.
- Bar chart: sales by category and region.
- Horizontal bar chart: top 10 products by sales.
- Donut chart: sales by customer segment.
- Slicers: order date, category, region and customer segment.

## Limitations
- Synthetic practice data, not real customer or company data.
- One row represents one order in this starter dataset; each order_id is unique.
- Costs are estimated using synthetic assumptions. Profit should be treated as illustrative.
- The data is suitable for demonstrating data cleaning, SQL aggregation and dashboard design, not for real commercial decisions.

## Repository contents
- `data/orders.csv` — 500 synthetic order records
- `sql/analysis_queries.sql` — PostgreSQL business analysis queries
- `python/analysis.py` — reproducible pandas analysis
- `README.md` — project guide and headline findings
