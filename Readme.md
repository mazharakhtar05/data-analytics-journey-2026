# Data Analytics Journey (2026)

**Author:** Mazhar Akhtar Ansari  
**Phase:** Phase 1 — Data Analytics (Part of my 2026 Data Science Roadmap)  
**Core Stack:** Python • NumPy • Pandas • Matplotlib • Seaborn • SQL • PostgreSQL • SQLite • SQLAlchemy

> **Transparency Note:** Every script, SQL query, notebook, and project in this repository is built from my own hands-on practice and learning throughout 2026. To organize my raw practice files into a clean, readable, and well-structured learning guide for others to follow, I used AI assistance to refine the documentation formatting and presentation.

---

## Overview

I started my Data Science journey in **January 2026**, beginning with **Phase 1: Data Analytics**. This repository documents my month-by-month progression—from core Python data structures and vectorized NumPy operations to Pandas data wrangling, exploratory visualization, relational schema design, PostgreSQL window queries, and automated ETL pipelines.

Each numbered folder contains standalone, runnable scripts and Jupyter Notebooks with inline notes explaining *why* specific techniques are used in real analytical workflows.

---

## 2026 Chronological Roadmap

| Period | Module / Milestone | Focus & Deliverables |
| :--- | :--- | :--- |
| **Jan 2026** | **Python & NumPy Core** | Nested data structures, comprehensions, file I/O, exception handling, regex/date cleaning, NumPy broadcasting, boolean masking, and `np.nan` handling. |
| **Feb 2026** | **Pandas & Visualization** | Multi-table merges without fan-out duplicates, group-wise imputation, `.str`/`.dt` wrangling, pivot tables, Matplotlib subplots, and Seaborn statistical charts. |
| **Mar 2026** | **SQL & PostgreSQL Mastery** | Normalized schema design (`PK`/`FK`/`CHECK`), `INNER`/`LEFT` joins, `HAVING` segmentation, CTEs (`WITH`), window functions (`RANK`, `DENSE_RANK`, `LAG`), and `EXTRACT()` bucketing. |
| **Apr 2026** | **Pre-Project EDA & Statistics** | Python-to-SQLite workflows (`pd.read_sql_query`), skewness & IQR outliers, hypothesis testing (`ttest_ind`, `chi2_contingency`), and cohort retention heatmaps.<br>*Certification:* **Data Fundamentals — IBM (Apr 2026)** |
| **May – Jun 2026** | **Project 1: Customer Churn & Retention Analysis** | Consolidated 3 SQLite tables (5,000 subscribers, billing plans, 10,563 support tickets) to investigate a 27.72% overall churn rate across plans and escalation tiers. |
| **Jul 2026** | **Database Normalization & SQLAlchemy Bridge** | 1NF–3NF decomposition, rolling window frames (`ROWS BETWEEN`), `generate_series()` calendar gap filling, and loading DataFrames via `SQLAlchemy`. |
| **Aug – Sep 2026** | **Project 2: Zomato Food Delivery Relational SQL Analysis** | Architected a 5-table PostgreSQL schema (`customers`, `restaurants`, `orders`, `riders`, `deliveries`), segmented repeat buyers (`>5` orders, `>1,000` spend), and built 2-hour demand-window queries.<br>*Certification:* **Exploratory Data Analysis — Infosys (Sep 2026)** |
| **Oct – Nov 2026** | **Project 3: Walmart Retail Sales & Profit Analysis** | Engineered an automated Python-to-PostgreSQL ETL pipeline (cleaning 10,051 raw rows down to 9,969 valid records across 100 branches) and executed 10 KPI & YoY window queries. |
| **Dec 2026 *(Current)*** | **ETL Automation, F1 Telemetry EDA & Ongoing Practice** | Modular ETL templates, automated pre-load data quality assertions, Formula 1 race pace EDA, and continuous SQL/Pandas analytical drills before moving into Phase 2 (Statistics & ML). |

---

## Repository Structure

```text
data-analytics-journey-2026/
├── README.md                          # Master timeline, skill checklist & project links
├── 01_python_for_data_analysis/       # Jan 2026: Data structures, file I/O, regex, log parsing
├── 02_numpy_fundamentals/             # Jan 2026: Arrays, broadcasting, axis logic, NaN handling
├── 03_pandas_data_wrangling/          # Feb 2026: Cleaning, groupby, pivots, safe multi-table joins
├── 04_data_visualization/             # Feb 2026: Matplotlib subplots, Seaborn EDA & cheatsheet
├── 05_sql_and_postgresql/             # Mar 2026: Constraints, joins, CTEs, window functions
├── 06_mini_eda_practice/              # Apr 2026: SQLite integration, hypothesis tests & cohorts
├── 07_advanced_sql_and_modeling/      # Jul 2026: 1NF-3NF modeling, rolling frames & SQLAlchemy
└── 08_etl_and_ongoing_practice/       # Dec 2026: Modular ETL, data quality checks & F1 EDA
```

---

## Featured Capstone Projects (2026)

1. **Walmart Retail Sales & Profit Analysis** *(Oct – Nov 2026)*  
   *Stack:* Python, Pandas, SQLAlchemy, PostgreSQL  
   *Highlights:* Automated ETL pipeline cleaning 10,051 raw retail transactions (removing 51 duplicates and 31 nulls) across 100 branches; uncovered top segments (Fashion Accessories at \$489.5K revenue / \$192.3K profit), peak Afternoon shift demand (4,636 transactions), Credit Card share (42.7%), and branch YoY declines up to 62.62% (`WALM045`).

2. **Zomato Food Delivery Relational SQL Analysis** *(Aug – Sep 2026)*  
   *Stack:* PostgreSQL, SQL, Data Modeling  
   *Highlights:* Normalized 5-table relational database schema with primary/foreign key constraints; used `DENSE_RANK()`, `HAVING` filters, and `CASE`/`EXTRACT` 2-hour demand bucketing to analyze customer lifetime spend, repeat orders, and delivery bottlenecks.

3. **Customer Churn & Retention Analysis** *(May – Jun 2026)*  
   *Stack:* Python, Pandas, Matplotlib, Seaborn, SQLite  
   *Highlights:* Consolidated 5,000 subscribers, billing plans, and 10,563 support tickets; engineered `tenure_days`, `complaint_count`, `escalations`, and `churn_risk` tiers, revealing Basic plan churn at 32.96% (vs. 19.18% for Premium) and 33.12% customer escalation rates.

---

## Certifications
* **Exploratory Data Analysis** — Infosys *(Sep 2026)*
* **Data Fundamentals** — IBM *(Apr 2026)*
* **SQL for Data Science** — UC Davis *(Aug 2025)*

---

## Connect
* **GitHub:** [github.com/mazharakhtar05](https://github.com/mazharakhtar05)
* **LinkedIn:** [linkedin.com/in/mazharakhtar](https://linkedin.com/in/mazharakhtar)
