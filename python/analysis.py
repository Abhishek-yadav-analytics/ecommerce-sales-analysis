"""Reproduce and validate the synthetic e-commerce portfolio dataset."""
from pathlib import Path
import pandas as pd

DATA = Path(__file__).resolve().parents[1] / "data" / "orders.csv"
df = pd.read_csv(DATA, parse_dates=["order_date"])

required = {
    "order_id", "order_date", "category", "subcategory", "product",
    "region", "city", "quantity", "unit_price_inr", "discount_pct",
    "sales_inr", "cost_inr", "profit_inr", "payment_method",
    "customer_segment",
}
missing_columns = required - set(df.columns)
if missing_columns:
    raise ValueError(f"Missing required columns: {sorted(missing_columns)}")

print("Rows:", len(df))
print("Duplicate order IDs:", int(df["order_id"].duplicated().sum()))
print("Missing values by column:\n", df.isna().sum())
print("Date range:", df["order_date"].min().date(), "to", df["order_date"].max().date())

# Validate business arithmetic, allowing for paise-level rounding.
expected_sales = df["quantity"] * df["unit_price_inr"] * (1 - df["discount_pct"] / 100)
sales_errors = (df["sales_inr"] - expected_sales).abs() > 0.011
profit_errors = (df["profit_inr"] - (df["sales_inr"] - df["cost_inr"])).abs() > 0.011
print("Rows with sales calculation mismatch:", int(sales_errors.sum()))
print("Rows with profit calculation mismatch:", int(profit_errors.sum()))

if df["order_id"].duplicated().any():
    raise ValueError("Order IDs must be unique for this one-row-per-order dataset.")
if df.isna().any().any():
    raise ValueError("Dataset contains missing values.")
if (df["quantity"] <= 0).any() or not df["discount_pct"].between(0, 100).all():
    raise ValueError("Invalid quantity or discount percentage.")
if sales_errors.any() or profit_errors.any():
    raise ValueError("Sales or profit calculations do not reconcile.")

# Overall KPIs
sales = df["sales_inr"].sum()
profit = df["profit_inr"].sum()
orders = df["order_id"].nunique()
print("\nOVERALL KPIs")
print({
    "orders": orders,
    "units": int(df["quantity"].sum()),
    "sales_inr": round(sales, 2),
    "profit_inr": round(profit, 2),
    "average_order_value_inr": round(sales / orders, 2),
    "profit_margin_pct": round(profit / sales * 100, 2),
})

for field in ["category", "region", "customer_segment", "payment_method"]:
    print(f"\nBY {field.upper()}")
    summary = df.groupby(field).agg(
        orders=("order_id", "nunique"),
        sales_inr=("sales_inr", "sum"),
        profit_inr=("profit_inr", "sum"),
    ).sort_values("sales_inr", ascending=False)
    summary["profit_margin_pct"] = summary["profit_inr"] / summary["sales_inr"] * 100
    print(summary.round(2).to_string())

print("\nMONTHLY TREND")
monthly = df.groupby(df["order_date"].dt.to_period("M")).agg(
    orders=("order_id", "nunique"),
    sales_inr=("sales_inr", "sum"),
    profit_inr=("profit_inr", "sum"),
)
print(monthly.round(2).to_string())
