# Project 2 — Power BI dashboard build guide

## 1. Load and prepare the data
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV** and choose `data/orders.csv`.
3. Select **Transform Data** and confirm the column names are correct.
4. Set `order_date` to Date; `quantity` to Whole number; and `unit_price_inr`, `discount_pct`, `sales_inr`, `cost_inr`, and `profit_inr` to Decimal number.
5. Keep the other columns as Text.
6. Select **Close & Apply**. In the Fields pane, rename the imported table to `ecommerce_orders` so the supplied DAX measures work.

## 2. Add the measures
Open `powerbi/ecommerce_measures.dax`. Create each measure separately using **Modeling → New measure**. The measures calculate total sales, estimated profit, orders, units sold, average order value, profit margin and average discount.

Format `Total Sales INR`, `Total Profit INR` and `Average Order Value INR` as Currency (₹); format `Profit Margin %` and `Average Discount %` as Percentage.

## 3. Build the one-page report
- Top row KPI cards: Total Sales INR, Total Profit INR, Total Orders, Average Order Value INR, Profit Margin %.
- Line chart: `order_date` by month on the X-axis, with `sales_inr` and `profit_inr` as values.
- Bar chart: `category` by `sales_inr`.
- Column chart: `region` by `profit_inr`.
- Horizontal bar chart: `product` by `sales_inr`; apply a Top N filter of 10 by sales.
- Donut chart: `customer_segment` by `sales_inr`.
- Add slicers for `order_date`, `category`, `region` and `customer_segment`.

## 4. Validate before saving
The imported data and measures should show:
- Rows / distinct orders: 500
- Duplicate order IDs: 0
- Units sold: 1,255
- Total sales: ₹83,04,443.50
- Estimated profit: ₹30,05,221.09
- Average order value: ₹16,608.89
- Profit margin: 36.19%

If the totals differ, check that all 500 CSV rows loaded, the numeric columns are numeric, and the table is named `ecommerce_orders`.

## 5. Save the actual report
Save the finished report as `Ecommerce_Sales_Analysis.pbix`. Reopen it once to confirm it works, then upload the PBIX file to this repository under `powerbi/`. Only after that should the project be described as having a completed Power BI report.

**Important:** `dashboard/ecommerce_dashboard_preview.svg` is a static design preview, not a Power BI report or screenshot. The source dataset is synthetic and estimated costs are illustrative.
