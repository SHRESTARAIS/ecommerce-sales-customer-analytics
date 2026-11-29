
# Project: E-Commerce Sales & Customer Analytics
# Phase 4: Python EDA and RFM Segmentation

from pathlib import Path
from getpass import getpass

import pandas as pd
import numpy as np
import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import seaborn as sns

from sqlalchemy import create_engine
from sqlalchemy.engine import URL

# ==========================================
# 1. Project configuration
# ==========================================

BASE = Path(r"D:\ecommerce-sales-customer-analytics")

OUTPUT = BASE / "data" / "processed"
CHARTS = BASE / "screenshots"
REPORTS = BASE / "reports"

for folder in [OUTPUT, CHARTS, REPORTS]:
    folder.mkdir(parents=True, exist_ok=True)

sns.set_theme(style="whitegrid")

# ==========================================
# 2. Connect to MySQL
# ==========================================

password = getpass("Enter MySQL password: ")

url = URL.create(
    "mysql+pymysql",
    username="root",
    password=password,
    host="localhost",
    port=3306,
    database="olist_ecommerce",
    query={"charset": "utf8mb4"}
)

engine = create_engine(url)

print("\nLoading analytical data...")

orders = pd.read_sql(
    "SELECT * FROM vw_order_analytics",
    engine
)

products = pd.read_sql(
    "SELECT * FROM vw_product_analytics",
    engine
)

engine.dispose()

print("Orders loaded:", len(orders))
print("Product rows loaded:", len(products))

# ==========================================
# 3. Python data quality checks
# ==========================================

date_columns = [
    "purchase_date",
    "delivered_date",
    "estimated_delivery_date"
]

for col in date_columns:
    orders[col] = pd.to_datetime(
        orders[col], errors="coerce"
    )

products["purchase_date"] = pd.to_datetime(
    products["purchase_date"], errors="coerce"
)

numeric_columns = [
    "product_revenue",
    "freight_cost",
    "total_payment",
    "review_score",
    "delivery_days",
    "delay_days"
]

for col in numeric_columns:
    orders[col] = pd.to_numeric(
        orders[col], errors="coerce"
    )

products["product_price"] = pd.to_numeric(
    products["product_price"], errors="coerce"
)

products["freight_value"] = pd.to_numeric(
    products["freight_value"], errors="coerce"
)

quality = pd.DataFrame({
    "column": orders.columns,
    "missing_values": orders.isna().sum().values,
    "missing_pct": (
        orders.isna().mean().values * 100
    ).round(2)
})

quality.to_csv(
    OUTPUT / "data_quality_report.csv",
    index=False
)

print("\nDATA QUALITY")
print(quality.to_string(index=False))

print(
    "\nDuplicate order IDs:",
    orders["order_id"].duplicated().sum()
)

print(
    "Duplicate order item keys:",
    products.duplicated(
        ["order_id", "order_item_id"]
    ).sum()
)

assert orders["order_id"].is_unique

assert not products.duplicated(
    ["order_id", "order_item_id"]
).any()

# ==========================================
# 4. Filter delivered orders
# ==========================================

sales = orders[
    orders["order_status"] == "delivered"
].copy()

items = products[
    products["order_status"] == "delivered"
].copy()

print("\nDelivered orders:", len(sales))

# ==========================================
# 5. Outlier analysis using IQR
# ==========================================

q1 = products["product_price"].quantile(0.25)
q3 = products["product_price"].quantile(0.75)

iqr = q3 - q1

lower = q1 - 1.5 * iqr
upper = q3 + 1.5 * iqr

outliers = products[
    (products["product_price"] < lower) |
    (products["product_price"] > upper)
]

print("\nPRICE OUTLIER CHECK")
print("Lower IQR boundary:", round(lower, 2))
print("Upper IQR boundary:", round(upper, 2))
print("Potential outliers:", len(outliers))
print("Outliers retained for business analysis.")

# ==========================================
# 6. Calculate business KPIs
# ==========================================

revenue = sales["product_revenue"].sum()

total_orders = len(sales)

total_customers = sales[
    "customer_unique_id"
].replace("", np.nan).nunique()

aov = revenue / total_orders

known_delivery = sales[
    sales["delivery_status"].isin(
        ["On Time", "Late"]
    )
]

on_time_pct = (
    known_delivery["delivery_status"]
    .eq("On Time").mean() * 100
)

avg_review = sales["review_score"].mean()

kpis = pd.DataFrame({
    "Metric": [
        "Revenue BRL",
        "Delivered Orders",
        "Unique Customers",
        "Average Order Value",
        "On Time Delivery %",
        "Average Review Score"
    ],
    "Value": [
        revenue,
        total_orders,
        total_customers,
        aov,
        on_time_pct,
        avg_review
    ]
})

kpis["Value"] = kpis["Value"].round(2)

print("\nBUSINESS KPIs")
print(kpis.to_string(index=False))

kpis.to_csv(
    OUTPUT / "kpi_summary.csv",
    index=False
)

# ==========================================
# 7. Monthly revenue analysis
# ==========================================

sales["order_month"] = (
    sales["purchase_date"]
    .dt.to_period("M").astype(str)
)

monthly = (
    sales.groupby("order_month")
    .agg(
        revenue=("product_revenue", "sum"),
        orders=("order_id", "nunique")
    )
    .reset_index()
    .sort_values("order_month")
)

monthly["growth_pct"] = (
    monthly["revenue"].pct_change(
        fill_method=None
    ) * 100
)

monthly.to_csv(
    OUTPUT / "monthly_sales.csv",
    index=False
)

plt.figure(figsize=(12, 5))

plt.plot(
    monthly["order_month"],
    monthly["revenue"],
    marker="o"
)

plt.title("Monthly E-Commerce Revenue")
plt.xlabel("Month")
plt.ylabel("Revenue (BRL)")
plt.xticks(rotation=60)
plt.tight_layout()

plt.savefig(
    CHARTS / "02_monthly_revenue.png",
    dpi=200
)

plt.close()

# ==========================================
# 8. Top product categories
# ==========================================

categories = (
    items.groupby("product_category")
    ["product_price"].sum()
    .sort_values(ascending=False)
)

top_categories = categories.head(10)

plt.figure(figsize=(10, 6))

top_categories.sort_values().plot(
    kind="barh"
)

plt.title("Top 10 Categories by Revenue")
plt.xlabel("Revenue (BRL)")
plt.ylabel("Product Category")
plt.tight_layout()

plt.savefig(
    CHARTS / "03_top_categories.png",
    dpi=200
)

plt.close()

categories.rename("revenue").to_csv(
    OUTPUT / "category_sales.csv"
)

# ==========================================
# 9. State-wise revenue
# ==========================================

states = (
    sales.groupby("customer_state")
    ["product_revenue"].sum()
    .sort_values(ascending=False)
)

plt.figure(figsize=(10, 6))

states.head(10).sort_values().plot(
    kind="barh"
)

plt.title("Top 10 States by Revenue")
plt.xlabel("Revenue (BRL)")
plt.ylabel("Customer State")
plt.tight_layout()

plt.savefig(
    CHARTS / "04_state_revenue.png",
    dpi=200
)

plt.close()

# ==========================================
# 10. RFM customer segmentation
# ==========================================

rfm_source = sales.dropna(
    subset=[
        "customer_unique_id",
        "purchase_date",
        "product_revenue"
    ]
).copy()

rfm_source = rfm_source[
    rfm_source["customer_unique_id"]
    .str.strip().ne("")
]

reference_date = (
    rfm_source["purchase_date"].max()
    .normalize() + pd.Timedelta(days=1)
)

rfm = (
    rfm_source.groupby("customer_unique_id")
    .agg(
        Recency=(
            "purchase_date",
            lambda x: (
                reference_date -
                x.max().normalize()
            ).days
        ),
        Frequency=("order_id", "nunique"),
        Monetary=("product_revenue", "sum")
    )
    .reset_index()
)

# Recency: lower values receive higher scores.
# Percentile ranking preserves tied values.

rfm["R_Score"] = np.ceil(
    rfm["Recency"]
    .rank(pct=True, ascending=False) * 5
).astype(int)

# Frequency: explicit purchase-count scoring.
# This avoids forcing one-time customers
# into artificial frequency quantiles.

rfm["F_Score"] = (
    rfm["Frequency"].clip(upper=5)
).astype(int)

# Monetary: higher spending gets higher scores.

rfm["M_Score"] = np.ceil(
    rfm["Monetary"]
    .rank(pct=True) * 5
).astype(int)

rfm["RFM_Score"] = (
    rfm["R_Score"].astype(str) +
    rfm["F_Score"].astype(str) +
    rfm["M_Score"].astype(str)
)

conditions = [
    (rfm["R_Score"] >= 4) &
    (rfm["Frequency"] >= 2) &
    (rfm["M_Score"] >= 4),

    (rfm["R_Score"] <= 2) &
    (
        (rfm["Frequency"] >= 2) |
        (rfm["M_Score"] >= 4)
    ),

    (rfm["Frequency"] >= 2),

    (rfm["R_Score"] >= 4) &
    (rfm["Frequency"] == 1)
]

labels = [
    "Champions",
    "At Risk",
    "Loyal Customers",
    "Potential Loyalists"
]

rfm["Segment"] = np.select(
    conditions,
    labels,
    default="Other Customers"
)

rfm.to_csv(
    OUTPUT / "rfm_customers.csv",
    index=False
)

segment_summary = (
    rfm.groupby("Segment")
    .agg(
        Customers=("customer_unique_id", "count"),
        Revenue=("Monetary", "sum"),
        Avg_Spending=("Monetary", "mean"),
        Avg_Frequency=("Frequency", "mean")
    )
    .reset_index()
)

segment_summary["Revenue_Share_Pct"] = (
    segment_summary["Revenue"] /
    segment_summary["Revenue"].sum() * 100
)

segment_summary = (
    segment_summary.round(2)
    .sort_values("Revenue", ascending=False)
)

print("\nRFM CUSTOMER SEGMENTS")
print(segment_summary.to_string(index=False))

segment_summary.to_csv(
    OUTPUT / "rfm_summary.csv",
    index=False
)

plt.figure(figsize=(10, 6))

sns.barplot(
    data=segment_summary,
    x="Revenue",
    y="Segment"
)

plt.title("Revenue by Customer Segment")
plt.xlabel("Revenue (BRL)")
plt.tight_layout()

plt.savefig(
    CHARTS / "05_rfm_segments.png",
    dpi=200
)

plt.close()

# ==========================================
# 11. Delivery delay vs review score
# ==========================================

delivery = known_delivery.dropna(
    subset=["review_score", "delay_days"]
).copy()

delivery_summary = (
    delivery.groupby("delivery_status")
    .agg(
        Reviewed_Orders=("order_id", "count"),
        Avg_Review=("review_score", "mean"),
        Avg_Delay=("delay_days", "mean")
    )
    .round(2)
    .reset_index()
)

print("\nDELIVERY VS CUSTOMER REVIEWS")
print(delivery_summary.to_string(index=False))

correlation = delivery[
    ["delay_days", "review_score"]
].corr(method="spearman").iloc[0, 1]

print(
    "Spearman correlation:",
    round(correlation, 4)
)

delivery_summary.to_csv(
    OUTPUT / "delivery_review_summary.csv",
    index=False
)

plt.figure(figsize=(7, 5))

sns.barplot(
    data=delivery_summary,
    x="delivery_status",
    y="Avg_Review"
)

plt.title("Delivery Performance vs Review Score")
plt.xlabel("Delivery Status")
plt.ylabel("Average Review Score")
plt.ylim(0, 5)
plt.tight_layout()

plt.savefig(
    CHARTS / "06_delivery_vs_reviews.png",
    dpi=200
)

plt.close()

# ==========================================
# 12. Repeat customer analysis
# ==========================================

repeat_customers = (
    rfm["Frequency"] > 1
).sum()

repeat_pct = (
    repeat_customers / len(rfm) * 100
)

print("\nCUSTOMER BEHAVIOUR")
print("Repeat customers:", repeat_customers)
print("Repeat customer %:", round(repeat_pct, 2))

# ==========================================
# 13. Export dashboard-ready datasets
# ==========================================

sales = sales.merge(
    rfm[["customer_unique_id", "Segment"]],
    on="customer_unique_id",
    how="left",
    validate="many_to_one"
)

sales["Segment"] = sales["Segment"].fillna(
    "Unclassified"
)

sales.to_csv(
    OUTPUT / "dashboard_orders.csv",
    index=False
)

items.to_csv(
    OUTPUT / "dashboard_products.csv",
    index=False
)

# ==========================================
# 14. Save results for executive summary
# ==========================================

report = [
    "E-COMMERCE ANALYTICS RESULTS",
    "=" * 45,
    "\nBUSINESS KPIs",
    kpis.to_string(index=False),
    "\nMONTHLY REVENUE",
    monthly.to_string(index=False),
    "\nTOP 10 PRODUCT CATEGORIES",
    top_categories.to_string(),
    "\nTOP 10 STATES",
    states.head(10).to_string(),
    "\nRFM SEGMENTATION",
    segment_summary.to_string(index=False),
    "\nDELIVERY AND REVIEWS",
    delivery_summary.to_string(index=False),
    f"\nSpearman correlation: {correlation:.4f}",
    f"\nRepeat customers: {repeat_customers}",
    f"Repeat customer percentage: {repeat_pct:.2f}%",
    f"\nPotential price outliers: {len(outliers)}",
    f"RFM reference date: {reference_date}"
]

report_text = "\n".join(report)

(REPORTS / "analysis_results.txt").write_text(
    report_text,
    encoding="utf-8"
)

print("\n" + "=" * 45)
print("PYTHON ANALYSIS COMPLETED")
print("5 EDA charts generated.")
print("Dashboard CSV files exported.")
print("RFM segmentation completed.")
print("Results saved to reports/analysis_results.txt")
print("=" * 45)
