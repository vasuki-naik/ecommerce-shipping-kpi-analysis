# E-Commerce Shipping KPI Dashboard with Root Cause Analysis

[![SQL](https://img.shields.io/badge/SQL-Advanced-blue)](https://github.com/vasuki-naik/ecommerce-shipping-kpi-analysis)
[![Python](https://img.shields.io/badge/Python-Pipeline-green)](https://github.com/vasuki-naik/ecommerce-shipping-kpi-analysis)
[![Status](https://img.shields.io/badge/Status-Complete-brightgreen)](https://github.com/vasuki-naik/ecommerce-shipping-kpi-analysis)

## Overview

When a stakeholder asks *"Why did our delivery performance drop this month?"*, most analysts build a dashboard. I investigated the root cause.

This project analyzes **99,441 orders** from the Olist Brazilian E-Commerce dataset to diagnose a **7.3 percentage-point drop** in On-Time Delivery rate. Using SQL across 8 relational tables, I isolated the problem to two specific segments — not a system-wide failure — and quantified the impact of fixing them.

## The Question

> *"OTD dropped 7.3 points month-over-month. Where should we focus to recover it?"*

## The Answer

**Delays aren't everywhere. They're concentrated.**

| Segment | Delay Rate | Impact |
|---|---|---|
| São Paulo (SP) | 15.6% across 3,164 orders | Highest volume — fixing this recovers ~2.4 OTD points |
| Heavy products (>2kg) | 20.6% delay rate | Construction, food, home utilities |
| SP + Heavy categories combined | — | **~65% of all delayed deliveries** |

This is a **segmented logistics problem**, not a systemic one. Targeted fixes in SP urban delivery + heavy-item handling solve the majority of the issue.

## How I Built It

**Architecture:** Raw CSVs (8 tables) → SQLite Database → 7 SQL Queries → Python Pipeline → Automated Charts

**SQL Skills Demonstrated:**
- **CTEs** — month-over-month KPI comparison
- **Multi-table JOINs** — orders → customers → products → sellers (4 tables in one query)
- **Window Functions** — 7-day rolling average delivery time by state
- **Conditional Aggregation** — on-time vs delayed classification using CASE WHEN
- **Impact Estimation** — quantifying how much fixing each segment improves overall OTD

**Python Pipeline:**
- Automated import of 8 CSV files into a relational database
- Executes all 7 SQL queries sequentially and exports results
- Calculates weight-vs-delivery correlation (0.42 — moderate positive)
- Auto-generates 3 professional charts (daily trend, region analysis, category analysis)

## Key Queries

| # | Query | What It Answers |
|---|---|---|
| 01 | KPI Summary | How bad is the drop month-over-month? |
| 02 | Daily Trend | When during the month did performance dip? |
| 03 | Root Cause: Region | Which states have the highest delay rates? |
| 04 | Root Cause: Product | Which product categories drive the most delays? |
| 05 | Combined Analysis | Which state + category combinations are worst? |
| 06 | Impact Estimation | How much OTD would we recover by fixing SP? |
| 07 | Rolling Average | 7-day moving trend using window functions |

## Sample SQL

```sql
-- 7-day rolling average delivery time by state (Window Function)
SELECT
    c.customer_state,
    DATE(o.order_purchase_timestamp) AS order_date,
    COUNT(DISTINCT o.order_id) AS daily_orders,
    ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
    ROUND(
        AVG(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp))) 
        OVER (PARTITION BY c.customer_state ORDER BY DATE(o.order_purchase_timestamp) 
              ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),
    1) AS rolling_7day_avg_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND c.customer_state IN ('SP', 'RJ', 'MG', 'MS')
GROUP BY c.customer_state, DATE(o.order_purchase_timestamp)
ORDER BY c.customer_state, order_date;
```

## Visualizations

![Daily OTD Trend](visualizations/daily_trend.png)

![Delay Rate by State](visualizations/region_delays.png)

![Delay Rate by Product Category](visualizations/category_delays.png)

## Business Recommendation

> *"Prioritize São Paulo urban logistics for heavy product categories. This single focus area addresses ~65% of all delayed deliveries without requiring system-wide changes."*

| Priority | Action | Estimated Impact |
|---|---|---|
| **High** | Pre-sort heavy items (>2kg) for morning delivery in SP | +2.4 OTD points |
| **Medium** | Audit RJ carrier performance on pet supplies (43.5% delay) | Fix worst-performing segment |
| **Medium** | Apply weight threshold for priority handling nationwide | Reduce category delays ~15% |
| **Monitor** | Track MS state separately — rural logistics is a different problem | Prevent future anomalies |

## Dataset

**Brazilian E-Commerce Public Dataset by Olist** (Kaggle)
- 8 relational tables: orders, customers, products, sellers, order_items, order_payments, order_reviews, geolocation
- 99,441 orders (2016–2018)
- Real commercial data from Brazil's largest e-commerce marketplace

## Technologies Used

| Technology | Application |
|---|---|
| **SQL (SQLite)** | CTEs, Window Functions, 4-table JOINs, conditional aggregation, subqueries |
| **Python** | Pandas, sqlite3, Matplotlib — full pipeline automation |
| **Data Visualization** | Auto-generated charts via Matplotlib |

## Project Structure
```
📁 ecommerce-shipping-kpi-analysis/
├── 📁 data/                          # Raw CSVs (not committed to Git)
├── 📁 sql_queries/                   # 7 analytical SQL queries
│   ├── 01_kpi_summary.sql            # Month-over-month KPI comparison
│   ├── 02_daily_kpi_trend.sql        # Daily OTD tracking
│   ├── 03_root_cause_region.sql      # Delay rates by state
│   ├── 04_root_cause_product_category.sql  # Delay rates by product
│   ├── 05_root_cause_combined.sql    # State × Category intersection
│   ├── 06_impact_estimation.sql      # Quantified recovery potential
│   └── 07_rolling_avg_delivery.sql   # Window function: 7-day trend
├── 📁 output/                        # Query results (CSV)
├── 📁 visualizations/                # Auto-generated charts (PNG)
├── 📄 README.md                      # You are here
├── 📄 insights_summary.md            # Executive summary for stakeholders
├── 🐍 run_analysis.py                # Complete ETL + analysis pipeline
├── 🐍 create_charts.py               # Chart generation script
└── 🐍 check_columns.py               # Database schema explorer
```
## 🔧 Key Skills Demonstrated

| Skill | Evidence |
|------|---------|
| **Advanced SQL** | 7 production-quality queries using CTEs, window functions, and 4-table JOINs |
| **Python for Data** | Automated pipeline: data import → SQL execution → CSV export → visualization |
| **Business Analysis** | KPI diagnostics, root cause identification, and impact estimation |
| **Statistical Thinking** | Correlation analysis, segmentation, and threshold-based insights |
| **Data Storytelling** | Executive summary, visual insights, and actionable recommendations |
| **Relational Databases** | Designed and queried an 8-table normalized schema |

---

## 📐 Metric Definition

**On-Time Delivery (OTD)** is calculated at the **item level**.

- A single order may contain multiple items with different delivery timelines  
- Items delivered before the estimated date are counted as on-time  
- This can result in aggregate OTD values exceeding 100%  

This approach reflects real-world e-commerce logistics, where early deliveries can offset delays at scale.

---

## 👤 About Me

Data-focused IT undergraduate with hands-on experience in **SQL, Python, Power BI, and Machine Learning**.  

I build projects that focus on **solving business problems and generating actionable insights**, not just visualizing data.

- 🔗 Portfolio: [portfolio-link]  
- 💼 LinkedIn: [linkedin-link]  
- 💻 GitHub: [github-link]  
