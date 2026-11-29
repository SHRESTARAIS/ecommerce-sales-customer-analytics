

<div align="center">



\# 🛒 E-Commerce Sales \& Customer Analytics



\### End-to-End Data Analytics \& Business Intelligence Project



!\[MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge\&logo=mysql\&logoColor=white)

!\[Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge\&logo=python\&logoColor=white)

!\[Power BI](https://img.shields.io/badge/Power\_BI-F2C811?style=for-the-badge\&logo=powerbi\&logoColor=black)

!\[Tableau](https://img.shields.io/badge/Tableau-E97627?style=for-the-badge\&logo=tableau\&logoColor=white)

!\[Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge\&logo=pandas\&logoColor=white)



\*\*1.55M+ Records | 9 Datasets | R$13.22M Revenue | 2 BI Dashboards\*\*



\[Power BI Dashboard](#power-bi-dashboard) •

\[Tableau Dashboard](#tableau-dashboard) •

\[Key Insights](#key-business-insights) •

\[Recommendations](#business-recommendations)



</div>



\---



\## 📌 Project Overview



This end-to-end data analytics project explores the Brazilian 

e-commerce marketplace using the publicly available Olist dataset.



The project transforms raw transactional data into actionable 

business insights through SQL-based data cleaning, Python-based 

exploratory data analysis, customer segmentation, and interactive 

business intelligence dashboards.



The primary objective is to support data-driven decision-making 

across sales, customer retention, regional performance, logistics, 

and customer satisfaction.



\## 🎯 Business Objectives



\- Identify revenue trends and seasonal sales patterns.

\- Determine the highest-performing product categories.

\- Analyze regional sales performance across Brazilian states.

\- Understand customer purchasing behavior and retention.

\- Segment customers using RFM analysis.

\- Evaluate the relationship between delivery delays and reviews.

\- Provide actionable recommendations for business improvement.



\---



\## 📊 Executive KPI Summary



| Key Performance Indicator | Result |

|:--------------------------|----------------:|

| 💰 Total Product Revenue | R$13,221,498.11 |

| 📦 Delivered Orders | 96,478 |

| 👥 Unique Customers | 93,358 |

| 🛒 Average Order Value | R$137.04 |

| 🚚 On-Time Delivery Rate | 93.23% |

| ⭐ Average Review Score | 4.16 / 5 |

| 🔁 Repeat Customer Rate | 3.00% |

| 💾 Total Records Imported | 1,550,922 |



> Revenue represents product sales from delivered orders, excluding 

> freight charges. On-time delivery rate is calculated using delivered 

> orders with known delivery dates.



\---



\## 📈 Dashboard Previews



\### Power BI Dashboard



An interactive executive dashboard featuring revenue trends, 

regional performance, product categories, customer segmentation, 

delivery performance, and KPI cards.



!\[Power BI Dashboard](screenshots/powerbi\_dashboard.png)



\[Download Power BI Workbook](dashboards/powerbi/Olist\_Executive\_Dashboard.pbix)



\### Tableau Dashboard



A business intelligence dashboard visualizing sales performance, 

regional revenue distribution, delivery performance, and executive KPIs.



!\[Tableau Dashboard](screenshots/tableau\_dashboard.png)



\[\*\*Explore the Interactive Tableau Dashboard →\*\*](https://public.tableau.com/app/profile/shresta.rai.s/viz/E-CommerceSalesCustomerAnalytics-OlistBrazil/E-COMMERCESALESCUSTOMERANALYTICS)



\[Download Tableau Workbook](dashboards/tableau/Olist\_Executive\_Dashboard.twbx)



\---



\## 📁 Dataset Description



\*\*Source:\*\* \[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)



The dataset contains anonymized commercial transactions from 

the Brazilian e-commerce marketplace between 2016 and 2018.



| Dataset | Records |

|:--------|--------:|

| Customers | 99,441 |

| Orders | 99,441 |

| Order Items | 112,650 |

| Order Payments | 103,886 |

| Order Reviews | 99,224 |

| Products | 32,951 |

| Sellers | 3,095 |

| Geolocation | 1,000,163 |

| Category Translation | 71 |

| \*\*Total\*\* | \*\*1,550,922\*\* |



The total represents records across all nine datasets, not 

individual orders.



\---



\## 🛠️ Tools \& Technologies



| Technology | Application |

|:-----------|:------------|

| MySQL | Database management, data cleaning and business queries |

| Python | Exploratory data analysis and customer segmentation |

| Pandas | Data manipulation and aggregation |

| NumPy | Numerical calculations |

| Matplotlib | Data visualization |

| Power BI | Interactive dashboards and KPI reporting |

| Tableau | Business intelligence and visual storytelling |

| Git \& GitHub | Version control and project documentation |



\---



\## ⚙️ Project Workflow



```mermaid

flowchart TD

&#x20;   A\[Olist Dataset - 9 CSV Files] --> B\[Python Data Import]

&#x20;   B --> C\[MySQL Database]

&#x20;   C --> D\[Data Quality Validation]

&#x20;   D --> E\[Data Cleaning and Transformation]

&#x20;   E --> F\[SQL Analytical Views]

&#x20;   F --> G\[SQL Business Analysis]

&#x20;   F --> H\[Python EDA]

&#x20;   H --> I\[RFM Customer Segmentation]

&#x20;   G --> J\[Analytical Datasets]

&#x20;   I --> J

&#x20;   J --> K\[Power BI Dashboard]

&#x20;   J --> L\[Tableau Dashboard]

&#x20;   K --> M\[Business Insights and Recommendations]

&#x20;   L --> M

```



\---



\## 🧹 Data Cleaning \& Validation



Data quality checks were performed before conducting business analysis.



| Data Quality Check | Result |

|:-------------------|-------:|

| Missing customer IDs | 0 |

| Missing purchase dates | 0 |

| Missing product categories | 610 |

| Missing delivery dates | 2,965 |

| Missing review comments | 58,256 |

| Delivered orders missing delivery date | 8 |

| Invalid prices | 0 |

| Invalid freight values | 0 |

| Invalid review scores | 0 |

| Orders without matching customers | 0 |

| Order items without matching products | 0 |



\### Data Preparation Techniques



\- Missing-value assessment and handling.

\- Duplicate and uniqueness validation.

\- Date format conversion using STR\_TO\_DATE.

\- Referential integrity validation.

\- Identification of price outliers using the IQR method.

\- Retention of valid high-value transactions.

\- Creation of reusable analytical SQL views.

\- Prevention of double counting through appropriate aggregation.



\---



\## 🗄️ SQL Analysis



The relational database was developed using MySQL.



\### SQL Concepts Applied



\- INNER JOIN and LEFT JOIN

\- GROUP BY and HAVING

\- Common Table Expressions (CTEs)

\- Window functions

\- CASE WHEN expressions

\- Aggregate functions

\- Date and time functions

\- Analytical views

\- Database indexing



\### Analytical Views



| View | Granularity | Records |

|:-----|:------------|--------:|

| vw\_order\_analytics | One record per order | 99,441 |

| vw\_product\_analytics | One record per order item | 112,650 |



These views provide reusable analytical datasets while preserving 

the appropriate level of detail for order-level and product-level 

analysis.



\[Explore SQL Scripts](sql/)



\---



\## 🔍 Key Business Insights



\### 1. Monthly Revenue Trends



!\[Monthly Revenue](screenshots/02\_monthly\_revenue.png)



\- November 2017 recorded the highest monthly revenue of R$987,765.37.

\- Revenue increased approximately 52.37% compared with October 2017.

\- Monthly revenue trends reveal changes in demand throughout the 

&#x20; analysis period.



\*\*Business implication:\*\* Inventory, marketing and operational 

capacity can be planned around observed periods of high demand.



\### 2. Product Category Performance



!\[Top Categories](screenshots/03\_top\_categories.png)



| Product Category | Revenue (BRL) |

|:-----------------|--------------:|

| Health \& Beauty | 1,233,131.72 |

| Watches \& Gifts | 1,166,176.98 |

| Bed, Bath \& Table | 1,023,434.76 |

| Sports \& Leisure | 954,852.55 |

| Computers \& Accessories | 888,724.61 |



Health and Beauty was the highest revenue-generating category.



\*\*Business implication:\*\* Prioritize inventory availability and 

evaluate targeted promotions in high-performing categories.



\### 3. Regional Revenue Performance



!\[State Revenue](screenshots/04\_state\_revenue.png)



| State | Revenue (BRL) |

|:------|--------------:|

| São Paulo (SP) | 5,067,633.16 |

| Rio de Janeiro (RJ) | 1,759,651.13 |

| Minas Gerais (MG) | 1,552,481.83 |

| Rio Grande do Sul (RS) | 728,897.47 |

| Paraná (PR) | 666,063.51 |



São Paulo generated approximately 38.3% of total product revenue.



\*\*Business implication:\*\* Protect service quality in major markets 

while evaluating growth opportunities in other regions.



\### 4. RFM Customer Segmentation



RFM analysis segments customers using three behavioral dimensions:



\- \*\*Recency:\*\* How recently a customer purchased.

\- \*\*Frequency:\*\* How often a customer purchased.

\- \*\*Monetary:\*\* How much a customer spent.



!\[RFM Segments](screenshots/05\_rfm\_segments.png)



| Customer Segment | Customers | Revenue Share |

|:-----------------|----------:|--------------:|

| Potential Loyalists | 36,118 | 38.32% |

| At Risk | 14,705 | 30.70% |

| Other Customers | 40,731 | 27.35% |

| Champions | 931 | 2.31% |

| Loyal Customers | 873 | 1.32% |

| \*\*Total\*\* | \*\*93,358\*\* | \*\*100%\*\* |



\- At-risk customers generated approximately R$4.06 million.

\- Potential Loyalists represented a significant opportunity for 

&#x20; customer relationship development.

\- Only 3% of customers made repeat purchases during the observed period.



\*\*Business implication:\*\* Develop targeted retention campaigns and 

incentives for second purchases.



\### 5. Delivery Performance \& Customer Satisfaction



!\[Delivery vs Reviews](screenshots/06\_delivery\_vs\_reviews.png)



| Delivery Status | Average Review Score |

|:----------------|---------------------:|

| On-Time Delivery | 4.29 / 5 |

| Late Delivery | 2.27 / 5 |



Late deliveries received substantially lower average review scores, 

with a difference of 2.02 points.



Spearman correlation between delivery delay and review score: -0.1762.



\*\*Business implication:\*\* Delivery performance is associated with 

customer satisfaction. The observed relationship does not establish 

causation.



\---



\## 💡 Business Recommendations



| Business Area | Recommendation | KPI to Monitor |

|:--------------|:---------------|:---------------|

| Customer Retention | Target at-risk customers with personalized reactivation campaigns | Repeat purchase rate |

| Customer Loyalty | Encourage second purchases through relevant offers | Customer purchase frequency |

| Logistics | Monitor delayed shipments and improve delivery communication | On-time delivery rate |

| Product Strategy | Maintain inventory availability in leading categories | Category revenue |

| Regional Strategy | Evaluate logistics and marketing opportunities by state | Regional revenue growth |

| Customer Experience | Analyze low-review orders to identify service issues | Average review score |



These recommendations are based on historical analysis and represent 

opportunities for further evaluation, not measured intervention results.



\---



\## 📂 Repository Structure



```text

ecommerce-sales-customer-analytics/

│

├── 01\_import\_data.py

├── README.md

├── .gitignore

│

├── sql/

│   ├── 01\_database\_setup.sql

│   ├── 02\_data\_validation.sql

│   ├── 03\_schema\_analysis.sql

│   ├── 04\_data\_cleaning.sql

│   ├── 05\_analytical\_views.sql

│   ├── 06\_indexes.sql

│   ├── 07\_business\_analysis.sql

│   └── 08\_date\_conversion\_debug.sql

│

├── notebooks/

│   └── 02\_python\_analysis.py

│

├── dashboards/

│   ├── powerbi/

│   │   └── Olist\_Executive\_Dashboard.pbix

│   └── tableau/

│       └── Olist\_Executive\_Dashboard.twbx

│

├── reports/

│   └── analysis\_results.txt

│

└── screenshots/

&#x20;   ├── 02\_monthly\_revenue.png

&#x20;   ├── 03\_top\_categories.png

&#x20;   ├── 04\_state\_revenue.png

&#x20;   ├── 05\_rfm\_segments.png

&#x20;   ├── 06\_delivery\_vs\_reviews.png

&#x20;   ├── powerbi\_dashboard.png

&#x20;   └── tableau\_dashboard.png

```



\---



\## 🚀 Run the Project Locally



\### Prerequisites



\- Python 3

\- MySQL Server and MySQL Workbench

\- Power BI Desktop

\- Tableau Public or Tableau Desktop



\### Setup



1\. Clone the repository.



```bash

git clone https://github.com/SHRESTARAIS/ecommerce-sales-customer-analytics.git

```



2\. Download the Olist dataset from Kaggle.

3\. Create the `data/raw` and `data/processed` directories.

4\. Extract the nine CSV files into `data/raw`.

5\. Install the Python dependencies required by the scripts.

6\. Configure local dataset paths and MySQL connection settings.

7\. Execute the database setup and data import scripts.

8\. Execute the validation, cleaning and analytics SQL scripts.

9\. Run the Python analysis script.

10\. Open the Power BI or Tableau workbook and update data source 

&#x20;   connections if required.



Raw and processed CSV files are excluded from the Git repository.

Local configuration changes may be necessary before execution.



\---



\## ⚠️ Analysis Limitations



\- The dataset represents historical transactions from 2016–2018.

\- Customer segmentation reflects purchasing behavior within the 

&#x20; available observation period.

\- Product revenue excludes freight and does not represent profit.

\- Missing delivery dates and reviews affect relevant calculations.

\- Correlation between delivery delays and reviews does not establish 

&#x20; causation.

\- Business recommendations require further testing before implementation.



\---



\## 📚 Skills Demonstrated



\- Relational Database Management

\- SQL Query Development

\- Data Cleaning and Transformation

\- Exploratory Data Analysis

\- Statistical Analysis

\- Customer Segmentation

\- Business Intelligence

\- KPI Development

\- Dashboard Design

\- Data Storytelling

\- Business Problem Solving

\- Git and GitHub



\---



\## 👩‍💻 Author



\*\*Shresta Rai S\*\*



Computer Science \& Engineering Student | Aspiring Data Analyst / Business Analyst



Interested in transforming complex datasets into meaningful 

business insights through analytics and visualization.



\[GitHub Profile](https://github.com/SHRESTARAIS) |

\[Tableau Portfolio](https://public.tableau.com/app/profile/shresta.rai.s)



\---



\## 🙏 Acknowledgements



\- Olist for providing the Brazilian E-Commerce Public Dataset.

\- Kaggle for making the dataset available.

\- The open-source data analytics community.



<div align="center">



\*\*Turning Raw Data into Actionable Business Insights\*\*



⭐ If you find this project useful, consider starring the repository.



</div>



