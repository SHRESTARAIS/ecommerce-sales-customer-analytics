# E-Commerce Sales & Customer Analytics | Olist Brazil

**End-to-end Data Analytics and Business Intelligence Project**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white) ![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black) ![Tableau](https://img.shields.io/badge/Tableau-E97627?style=for-the-badge&logo=tableau&logoColor=white)

**1.55 million records • 9 datasets • R$13.22 million in product revenue • 2 BI dashboards**

[Power BI](#power-bi-dashboard) | [Tableau](#tableau-dashboard) | [Business Insights](#key-business-insights) | [Recommendations](#business-recommendations)

## Project Overview

An end-to-end analytics project using the Brazilian Olist e-commerce dataset to understand sales performance, customer retention, regional demand and delivery performance. The project combines relational data preparation in MySQL, exploratory analysis and RFM segmentation in Python, and executive reporting in Power BI and Tableau.

## Executive KPI Summary

| Metric | Result |
|---|---:|
| Product revenue | R$13,221,498.11 |
| Delivered orders | 96,478 |
| Unique customers | 93,358 |
| Average order value | R$137.04 |
| On-time delivery rate | 93.23% |
| Average review score | 4.16 / 5 |
| Repeat customer rate | 3.00% |

Revenue excludes freight and covers delivered orders. On-time delivery rate excludes delivered orders with unknown delivery dates.

## Power BI Dashboard

![Power BI Executive Dashboard](screenshots/powerbi_dashboard.png)

Revenue trends, category performance, regional sales, RFM customer segments and delivery performance, with year and state slicers.

[Power BI workbook (.pbix)](dashboards/powerbi/Olist_Executive_Dashboard.pbix)

## Tableau Dashboard

![Tableau Executive Dashboard](screenshots/tableau_dashboard.png)

Executive KPIs, monthly revenue, regional performance and delivery-related customer satisfaction.

**[Explore the interactive Tableau dashboard](https://public.tableau.com/app/profile/shresta.rai.s/viz/E-CommerceSalesCustomerAnalytics-OlistBrazil/E-COMMERCESALESCUSTOMERANALYTICS)** | [Tableau workbook (.twbx)](dashboards/tableau/Olist_Executive_Dashboard.twbx)

## Business Objectives

- Identify revenue trends and leading product categories.
- Understand regional sales and customer purchasing behavior.
- Identify retention opportunities through RFM segmentation.
- Evaluate the association between delivery delays and customer reviews.

## Dataset

Source: [Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), covering historical transactions from 2016 to 2018.

| Dataset | Records |
|---|---:|
| Customers | 99,441 |
| Orders | 99,441 |
| Order items | 112,650 |
| Payments | 103,886 |
| Reviews | 99,224 |
| Products | 32,951 |
| Sellers | 3,095 |
| Geolocation | 1,000,163 |
| Category translation | 71 |
| **Total** | **1,550,922** |

The total counts records across nine tables, not individual transactions.

## Analytical Workflow

```mermaid
flowchart TD
    A[9 CSV datasets] --> B[MySQL import and validation]
    B --> C[Data cleaning and analytical views]
    C --> D[SQL business analysis]
    C --> E[Python EDA and RFM segmentation]
    D --> F[Analytical datasets]
    E --> F
    F --> G[Power BI]
    F --> H[Tableau]
    G --> I[Business insights]
    H --> I
```

## Data Quality and SQL Analysis

- Validated missing values, uniqueness, date formats and referential integrity.
- Identified 610 missing product categories, 2,965 missing delivery dates and 58,256 missing review comments.
- Found no unmatched order customers or order-item products, and no invalid prices or review scores in the validation checks.
- Identified 8,427 price outliers using IQR and retained them rather than automatically deleting high-value transactions.
- Created reusable order-level and product-level views to preserve analytical granularity and avoid double counting.

| Analytical view | Granularity | Records |
|---|---|---:|
| `vw_order_analytics` | Order | 99,441 |
| `vw_product_analytics` | Order item | 112,650 |

**SQL skills:** Joins, CTEs, window functions, aggregation, CASE expressions, date conversion, views and indexing.

[Explore SQL scripts](sql/) | [Python analysis](notebooks/02_python_analysis.py)

## Key Business Insights

### 1. Monthly revenue trends

![Monthly Revenue](screenshots/02_monthly_revenue.png)

November 2017 recorded the highest monthly revenue of R$987,765.37, an increase of 52.37% compared with October 2017. The main trend chart focuses on January 2017 through August 2018 because earlier months have sparse observations.

### 2. Product category performance

![Top Product Categories](screenshots/03_top_categories.png)

Health and Beauty led product revenue at R$1.23 million, followed by Watches and Gifts at R$1.17 million and Bed, Bath and Table at R$1.02 million.

### 3. Regional sales performance

![State Revenue](screenshots/04_state_revenue.png)

São Paulo contributed R$5.07 million, approximately 38.3% of total product revenue, followed by Rio de Janeiro and Minas Gerais.

### 4. Customer segmentation (RFM)

![RFM Customer Segments](screenshots/05_rfm_segments.png)

RFM measures recency, frequency and monetary value to group customers by historical purchasing behavior. The reference date was August 30, 2018.

| Segment | Customers | Revenue share |
|---|---:|---:|
| Potential Loyalists | 36,118 | 38.32% |
| At Risk | 14,705 | 30.70% |
| Other Customers | 40,731 | 27.35% |
| Champions | 931 | 2.31% |
| Loyal Customers | 873 | 1.32% |

At-risk customers generated R$4.06 million in historical revenue. Only 3% of customers made repeat purchases during the observation period.

### 5. Delivery performance and customer satisfaction

![Delivery vs Reviews](screenshots/06_delivery_vs_reviews.png)

| Delivery status | Average review score |
|---|---:|
| On time | 4.29 / 5 |
| Late | 2.27 / 5 |

Late deliveries were associated with a 2.02-point lower average review score. Spearman correlation between delivery delay and review score was -0.1762; this does not establish causation.

## Business Recommendations

| Opportunity | Recommended action | KPI to monitor |
|---|---|---|
| Customer retention | Test targeted reactivation campaigns for at-risk customers | Repeat purchase rate |
| Customer loyalty | Test relevant second-purchase offers | Purchase frequency |
| Logistics | Monitor delayed shipments and improve delivery communication | On-time delivery rate |
| Product strategy | Maintain availability in leading categories | Category revenue |
| Regional strategy | Evaluate growth opportunities and service quality by state | Regional revenue |

These are proposed actions, not measured intervention results.

## Repository Structure

```text
ecommerce-sales-customer-analytics/
├── 01_import_data.py
├── README.md
├── sql/                 # Database setup, cleaning and business queries
├── notebooks/           # Python analysis and RFM segmentation
├── dashboards/
│   ├── powerbi/         # Power BI workbook
│   └── tableau/         # Tableau workbook
├── reports/             # Analytical results
└── screenshots/         # Dashboard previews and EDA charts
```

## Running the Project Locally

1. Clone this repository.
2. Download the nine CSV files from the linked Kaggle dataset into `data/raw/` and create `data/processed/`.
3. Install Python dependencies required by the scripts and configure a local MySQL server.
4. Review local paths and connection settings in the scripts. Keep credentials private.
5. Run database setup, data import, validation, cleaning and analytical SQL scripts in dependency order.
6. Run `notebooks/02_python_analysis.py`.
7. Open the BI workbooks and update local data source connections if needed.

Raw and processed CSV files are excluded from the repository. Local setup adjustments may be required.

## Limitations

- Historical data does not describe current market performance.
- Product revenue is not profit and excludes freight.
- Customer segmentation is limited to the observed purchasing period.
- Missing delivery dates and reviews affect relevant metrics.
- Observational associations do not establish causation.

## Author

**Shresta Rai S** — Computer Science & Engineering Student | Aspiring Data Analyst / Business Analyst

[GitHub](https://github.com/SHRESTARAIS) | [Tableau Portfolio](https://public.tableau.com/app/profile/shresta.rai.s)

Dataset credit: Olist and Kaggle.
