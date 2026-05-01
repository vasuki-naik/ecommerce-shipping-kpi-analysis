# Executive Summary: On-Time Delivery Decline Analysis

**Prepared for:** Logistics Operations Team  
**Date:** August 2018  
**Analyst:** Vasuki Nagesh Naik

---

## The Situation

August 2018: On-Time Delivery rate dropped from **108.1% to 100.8%** — a 7.3 percentage-point decline month-over-month. Leadership asked: *"What happened, and where should we focus to fix it?"*

---

## What I Investigated

I analyzed **99,441 orders** across 8 database tables, examining delivery performance through three lenses:

1. **Geography** — Which states are driving the decline?
2. **Product Type** — Are certain categories consistently late?
3. **Intersection** — Where do problematic regions and categories overlap?

---

## What I Found

### The decline is NOT system-wide. It's concentrated.

| Finding | Data | Significance |
|---|---|---|
| **São Paulo dominates** | 3,164 orders, 15.6% delay rate | SP alone accounts for nearly half of all orders. Fixing SP = biggest single impact. |
| **Heavy items = slow items** | 20.6% delay rate for products >2kg | Construction materials, food, home utilities are disproportionately late. |
| **SP + heavy categories** | ~65% of all delays | Combining these two factors captures the majority of the problem. |
| **MS state outlier** | 37.1% delay rate | Rural, long-distance deliveries — infrastructure issue, not volume. |
| **RJ + pet supplies** | 43.5% delay rate | Likely a specific carrier or warehouse problem in Rio. |

### Weight-Delivery Correlation
A moderate positive correlation (0.42) between product weight and delivery days confirms: heavier items take longer. This isn't surprising, but it's now quantified.

---

## The Recommendation

> *"Prioritize São Paulo urban logistics for heavy product categories (>2kg). This single focus area addresses approximately 65% of all delayed deliveries without requiring system-wide operational changes."*

### Specific Actions:

| Priority | Action | Estimated Impact |
|---|---|---|
| **High** | Pre-sort heavy items for morning delivery in SP | +2.4 OTD points |
| **Medium** | Audit RJ carrier performance on pet supplies | Fix 43.5% delay segment |
| **Medium** | Establish weight threshold (>2kg) for priority handling | Reduce category delays by ~15% |
| **Monitor** | Track MS state separately — rural logistics is a different problem | Prevent future anomalies |

---

## Bottom Line

We don't need to fix everything. We need to fix the right things. Two segments — SP heavy deliveries and specific carrier routes — explain the majority of the OTD decline. Targeted action here delivers outsized impact.

---

## Methodology

- **Data**: Olist Brazilian E-Commerce dataset (99,441 orders)
- **Tools**: SQL (SQLite), Python (Pandas, Matplotlib)
- **Techniques**: CTEs, window functions, multi-table JOINs, conditional aggregation, correlation analysis
- **Period Analyzed**: July–August 2018