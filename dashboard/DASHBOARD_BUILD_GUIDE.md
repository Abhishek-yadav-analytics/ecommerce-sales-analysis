# Project 2 — Dashboard build guide

## Data model
Import `data/orders.csv` into Power BI. Rename the table to `ecommerce_orders` if required.

Set data types:
- `order_date`: Date
- Category, Subcategory, Product, Region, City, Payment_Method, Customer_Segment: Text
- Quantity: Whole number
- Unit_Price_INR, Discount_Pct, Sales_INR, Cost_INR, Profit_INR: Decimal number

## Measures
Create the measures in `powerbi/ecommerce_measures.dax` one at a time using Modeling → New measure.

## Suggested one-page layout
1. Top row KPI cards: Total Sales INR, Total Profit INR, Total Orders, Average Order Value INR, Profit Margin %.
2. Left middle: monthly sales and profit line chart (order_date on axis).
3. Right middle: sales by category bar chart.
4. Bottom left: profit by region column chart.
5. Bottom middle: top 10 products by sales bar chart.
6. Bottom right: sales by customer segment donut chart.
7. Add slicers for order_date, category, region and customer_segment.

## Validation checks
- Total Orders should be 500 for the supplied file.
- Total Units Sold should be 1,255.
- Total Sales should be approximately ₹83,04,443.50.
- Total Profit should be approximately ₹30,05,221.09.
- Profit Margin should be approximately 36.19%.

If your totals differ, check that the CSV imported all 500 rows and that numeric columns were not imported as text. The source dataset is synthetic and these values are only for this practice project.
