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
Date range: 2 January 2025 to 31 December 2025  
Currency: INR

| Column | Meaning |
|---|---|
| order_id | Unique order identifier |
| order_date | Order date |
| category / subcategory / product | Product hierarchy |
| region / city | Customer shipping geography |
| quantity | Units in the order |
| unit_price_inr | Unit selling price before discount |
| discount_pct | Discount percentage |
| sales_inr | Net sales after discount |
| cost_inr | Estimated product cost |
| profit_inr | Sales less estimated cost |
| payment_method | Payment type |
| customer_segment | New, Returning or Loyalty |

See [DATA_VALIDATION.md](docs/DATA_VALIDATION.md) for row-level uniqueness, missing-value and financial arithmetic checks.

## Headline results
Calculated directly from the supplied synthetic dataset:

| KPI | Result |
|---|---:|
| Orders | 500 |
| Units sold | 1,255 |
| Net sales | ₹83,04,443.50 |
| Estimated profit | ₹30,05,221.09 |
| Average order value | ₹16,608.89 |
| Profit margin | 36.19% |

## Top-level findings
- Highest sales category: **Electronics** (₹55,50,813.50).
- Highest sales region: **South** (₹24,35,981.00).
- Highest sales customer segment: **Loyalty** (₹31,33,487.50).
- Profit is net sales less estimated synthetic cost; it is not audited financial data.

## Automated validation

A GitHub Actions workflow runs the Python data-quality analysis and PostgreSQL business queries against all 500 CSV records. It saves the execution output in `reports/` after a successful run.

## Tools and workflow
1. Inspect and validate the CSV using Python.
2. Import the CSV into PostgreSQL as `ecommerce_orders`.
3. Run [sql/analysis_queries.sql](sql/analysis_queries.sql) to answer the business questions.
4. Run [python/analysis.py](python/analysis.py) to reproduce the headline metrics and grouped summaries.
5. Use [dashboard/DASHBOARD_BUILD_GUIDE.md](dashboard/DASHBOARD_BUILD_GUIDE.md) and [powerbi/ecommerce_measures.dax](powerbi/ecommerce_measures.dax) to build the Power BI report.

## Executed analysis results

The SQL and Python analysis has been executed successfully in GitHub Actions using PostgreSQL 16 and Python 3.12. The output files are committed here:
- [Python analysis output](reports/python_analysis_output.txt)
- [PostgreSQL query results](reports/sql_analysis_output.txt)
- [SQL and Python findings with recommendations](docs/SQL_PYTHON_FINDINGS.md)
- [Successful GitHub Actions run](https://github.com/Abhishek-yadav-analytics/ecommerce-sales-analysis/actions/runs/48267265050)

## Interactive browser dashboard

An interactive HTML dashboard is included as a browser-based alternative to Power BI. Download [ecommerce_interactive_dashboard.html](dashboard/ecommerce_interactive_dashboard.html) and open it in a browser with an internet connection (Chart.js is loaded from a CDN). It includes KPI cards, month/category/region/customer-segment filters, sales trends, category and region charts, and a top-products table. **This is not a `.pbix` file.**

## Dashboard preview

![Static e-commerce dashboard preview](dashboard/ecommerce_dashboard_preview.svg)

This SVG is a static design preview based on the dataset; it is not an interactive Power BI report.

## Suggested Power BI dashboard
- KPI cards: Net Sales, Profit, Orders, Average Order Value, Profit Margin.
- Line chart: monthly sales and profit.
- Bar chart: sales by category and region.
- Horizontal bar chart: top 10 products by sales.
- Donut chart: sales by customer segment.
- Slicers: order date, category, region and customer segment.

## Limitations and completion status
- Synthetic practice data, not real customer or company data.
- One row represents one unique order; all 500 order IDs are unique.
- Costs are estimated using synthetic assumptions. Profit is illustrative.
- SQL and Python source files, DAX measures and a dashboard build guide are included.
- A native Power BI `.pbix` report and a genuine Power BI Desktop screenshot are **not yet included**. They must be created and checked in Power BI Desktop; the DAX file and build guide alone are not a completed Power BI report.

## Repository contents
- `data/orders.csv` — 500 synthetic order records
- `sql/analysis_queries.sql` — PostgreSQL setup and business analysis queries
- `python/analysis.py` — reproducible pandas analysis and data-quality checks
- `powerbi/ecommerce_measures.dax` — Power BI measures
- `dashboard/DASHBOARD_BUILD_GUIDE.md` — report layout and validation instructions
- `dashboard/ecommerce_dashboard_preview.svg` — static dashboard design preview
- `README.md` — project guide and headline findings
