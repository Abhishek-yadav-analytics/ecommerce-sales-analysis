# E-commerce Sales Analysis — SQL and Python findings

## Execution evidence
The project was executed through GitHub Actions on a temporary PostgreSQL 16 database and Python 3.12 environment. The workflow imported all rows from `data/orders.csv`, ran the Python analysis script, and executed every query in `sql/analysis_queries.sql`.

- [Python execution output](../reports/python_analysis_output.txt)
- [PostgreSQL query output](../reports/sql_analysis_output.txt)
- [GitHub Actions run](https://github.com/Abhishek-yadav-analytics/ecommerce-sales-analysis/actions/runs/48267265050)

## Dataset and quality checks
- 500 rows and 500 unique order IDs.
- No duplicate order IDs.
- No missing values in the 15 dataset columns.
- Date coverage: 2 January 2025 to 31 December 2025.
- No sales formula mismatches: `quantity × unit price × (1 − discount %)`.
- No profit formula mismatches: `sales − estimated cost`.

## Overall performance

| KPI | Result |
|---|---:|
| Orders | 500 |
| Units sold | 1,255 |
| Net sales | ₹83,04,443.50 |
| Estimated cost | ₹52,99,222.41 |
| Estimated profit | ₹30,05,221.09 |
| Average order value | ₹16,608.89 |
| Profit margin | 36.19% |

## Business findings

1. **Electronics is the leading sales category.** It generated ₹55,50,813.50 in net sales and ₹20,28,252.00 in estimated profit. It accounts for the largest revenue contribution in this synthetic dataset.
2. **South is the highest-sales region.** It generated ₹24,35,981.00 in net sales from 132 orders. West had the largest order count (137) but lower sales than South.
3. **Loyalty customers generated the most sales.** The segment contributed ₹31,33,487.50 across 158 orders and had the highest average order value at ₹19,832.20.
4. **March was the strongest month by sales.** March 2025 generated ₹11,78,561.50 from 53 orders. May was the weakest month at ₹2,87,670.50.
5. **Smartphone A was the top product by sales.** It generated ₹10,83,270.50 in net sales.
6. **Cash on Delivery and Net Banking had the most orders**, at 108 each. Cash on Delivery also generated the highest sales among payment methods at ₹21,58,310.50.
7. **Zero-discount orders had the highest margin** at 39.16%; the 15% discount group had the lowest margin at 33.50%. This is descriptive only and does not establish that discounts caused lower margins.

## Recommendations to investigate
- Review Electronics inventory, pricing and product availability because it contributes the largest share of sales and profit.
- Investigate why South has the highest sales while West has the highest order count; compare average order values and product mix.
- Explore loyalty-segment retention and repeat-purchase opportunities while checking whether the synthetic segment definitions reflect realistic customer behavior.
- Investigate the sharp month-to-month variation, especially the March peak and May dip, before proposing seasonal campaigns.
- Review discount profitability by product and category; test discount changes with controlled experiments rather than assuming the observed relationship is causal.

## Limitations
- This is synthetic practice data, not a real retailer's records.
- Product costs are generated estimates; profit is illustrative and not audited.
- Each row represents one order. The file has no customer-level history beyond the supplied customer segment, so customer lifetime value, repeat-purchase rates and cohort retention cannot be reliably calculated.
- Observed patterns are descriptive, not causal.
