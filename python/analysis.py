"""Reproduce key metrics for the synthetic e-commerce portfolio dataset."""
from pathlib import Path
import pandas as pd

DATA = Path(__file__).resolve().parents[1] / "data" / "orders.csv"
df = pd.read_csv(DATA, parse_dates=["order_date"])

# Basic quality checks
print("Rows:", len(df))
print("Duplicate order-line IDs:", df["order_id"].duplicated().sum())
print("Missing values by column:\n", df.isna().sum())
print("Date range:", df["order_date"].min().date(), "to", df["order_date"].max().date())

# Overall KPIs
sales = df["sales_inr"].sum()
profit = df["profit_inr"].sum()
orders = df["order_id"].nunique()
print("\nOVERALL KPIs")
print({"orders": orders, "units": int(df["quantity"].sum()),
       "sales_inr": round(sales, 2), "profit_inr": round(profit, 2),
       "average_order_value_inr": round(sales / orders, 2),
       "profit_margin_pct": round(profit / sales * 100, 2)})

for field in ["category", "region", "customer_segment", "payment_method"]:
    print(f"\nBY {field.upper()}")
    summary = df.groupby(field).agg(
        orders=("order_id", "nunique"),
        sales_inr=("sales_inr", "sum"),
        profit_inr=("profit_inr", "sum")
    ).sort_values("sales_inr", ascending=False)
    summary["profit_margin_pct"] = summary["profit_inr"] / summary["sales_inr"] * 100
    print(summary.round(2).to_string())

print("\nMONTHLY TREND")
monthly = df.groupby(df["order_date"].dt.to_period("M")).agg(
    orders=("order_id", "nunique"), sales_inr=("sales_inr", "sum"),
    profit_inr=("profit_inr", "sum"))
print(monthly.round(2).to_string())
