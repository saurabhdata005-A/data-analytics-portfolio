from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

# Run from repository root: python projects/03-python-eda/analysis.py
DATA = Path("datasets/sales_orders.csv")
OUT = Path("projects/03-python-eda/outputs")
OUT.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(DATA, parse_dates=["order_date"])

print("Shape:", df.shape)
print("\\nMissing values:\\n", df.isna().sum())
print("\\nDuplicate order IDs:", df["order_id"].duplicated().sum())
print("\\nNumeric summary:\\n", df[["quantity", "sales_amount", "cost_amount", "profit_amount"]].describe())

# Monthly sales
monthly = df.assign(month=df["order_date"].dt.to_period("M").astype(str)).groupby("month", as_index=False)["sales_amount"].sum()
monthly.to_csv(OUT / "monthly_sales.csv", index=False)

plt.figure(figsize=(10, 5))
plt.plot(monthly["month"], monthly["sales_amount"], marker="o")
plt.title("Monthly Sales (Synthetic Practice Data)")
plt.xlabel("Month")
plt.ylabel("Sales Amount")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()
plt.savefig(OUT / "monthly_sales.png", dpi=150)
plt.close()

# Sales by category
category = df.groupby("category", as_index=False)["sales_amount"].sum().sort_values("sales_amount", ascending=False)
category.to_csv(OUT / "sales_by_category.csv", index=False)

plt.figure(figsize=(8, 5))
plt.bar(category["category"], category["sales_amount"])
plt.title("Sales by Category (Synthetic Practice Data)")
plt.xlabel("Category")
plt.ylabel("Sales Amount")
plt.xticks(rotation=25, ha="right")
plt.tight_layout()
plt.savefig(OUT / "sales_by_category.png", dpi=150)
plt.close()

print("\\nMonthly sales saved to:", OUT / "monthly_sales.csv")
print("Charts saved in:", OUT)
