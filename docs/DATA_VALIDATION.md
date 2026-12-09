# Dataset validation report

## Scope
This report records independent checks of the complete `data/orders.csv` file in this repository. The data is synthetic and intended only for portfolio practice.

## Structural checks

| Check | Result |
|---|---:|
| Data rows | 500 |
| Unique order IDs | 500 |
| Duplicate order IDs | 0 |
| Missing values across all 15 columns | 0 |
| First order date | 2 January 2025 |
| Last order date | 31 December 2025 |
| Units sold | 1,255 |

## Financial arithmetic checks

Each row was checked against both formulas:

- `sales_inr = quantity × unit_price_inr × (1 − discount_pct / 100)`
- `profit_inr = sales_inr − cost_inr`

| Check | Rows with a mismatch |
|---|---:|
| Net sales calculation | 0 |
| Profit calculation | 0 |

## Reconciled headline totals

| Metric | Result |
|---|---:|
| Net sales | ₹83,04,443.50 |
| Estimated cost | ₹52,99,222.41 |
| Estimated profit | ₹30,05,221.09 |
| Average order value | ₹16,608.89 |
| Profit margin | 36.19% |

## Important interpretation
- Every row has a unique `order_id`, so row count and distinct order count are both 500 in this dataset.
- Costs are generated estimates, not actual supplier costs or audited financial figures.
- These checks establish internal consistency of the synthetic file; they do not establish that the data represents a real business.
- The Python script in `python/analysis.py` contains reproducible checks to run locally with pandas installed.
