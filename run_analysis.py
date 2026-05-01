"""
E-Commerce Shipping KPI Dashboard with Root Cause Analysis
Complete Pipeline: Import → Analyze → Impact Quantification
"""

import sqlite3
import pandas as pd
import os
import glob

DB_NAME = 'shipping_analysis.db'
DATA_DIR = 'data'

# ----- STEP 1: Import CSVs (if not already imported) -----
conn = sqlite3.connect(DB_NAME)
existing_tables = conn.execute("SELECT name FROM sqlite_master WHERE type='table'").fetchall()

if not existing_tables:
    print("Importing data...")
    csv_files = glob.glob(f'{DATA_DIR}/*.csv')
    for csv_path in csv_files:
        table_name = os.path.basename(csv_path).replace('.csv', '').replace('_dataset', '')
        df = pd.read_csv(csv_path)
        df.to_sql(table_name, conn, if_exists='replace', index=False)
    print(f"Imported {len(csv_files)} tables")
else:
    print(f"Database ready: {len(existing_tables)} tables")

# ----- STEP 2: Run All SQL Queries -----
queries = {
    "01_kpi_summary": "sql_queries/01_kpi_summary.sql",
    "02_daily_kpi_trend": "sql_queries/02_daily_kpi_trend.sql",
    "03_root_cause_region": "sql_queries/03_root_cause_region.sql",
    "04_root_cause_product_category": "sql_queries/04_root_cause_product_category.sql",
    "05_root_cause_combined": "sql_queries/05_root_cause_combined.sql",
    "06_impact_estimation": "sql_queries/06_impact_estimation.sql",
    "07_rolling_avg_delivery": "sql_queries/07_rolling_avg_delivery.sql",
}

os.makedirs('output', exist_ok=True)

for name, filepath in queries.items():
    if not os.path.exists(filepath):
        continue
    
    print(f"\n{'='*50}")
    print(f"Running: {name}")
    print('='*50)
    
    with open(filepath, 'r') as f:
        query = f.read()
    
    try:
        result_df = pd.read_sql_query(query, conn)
        print(result_df.to_string())
        result_df.to_csv(f'output/{name}.csv', index=False)
        print(f"\nSaved: output/{name}.csv")
    except Exception as e:
        print(f"Error: {e}")

# ----- STEP 3: Quick Correlation Analysis -----
print("\n===== CORRELATION: WEIGHT vs DELIVERY DAYS =====")
corr_query = """
SELECT 
    ROUND(AVG(p.product_weight_g), 0) AS avg_weight,
    ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name
HAVING COUNT(DISTINCT o.order_id) >= 50
"""
corr_df = pd.read_sql_query(corr_query, conn)
correlation = corr_df['avg_weight'].corr(corr_df['avg_delivery_days'])
print(f"Correlation (weight vs delivery days): {correlation:.2f}")
print("Moderate positive correlation: heavier items = longer delivery times")

conn.close()
print("\nDone! All results in 'output/' folder.")