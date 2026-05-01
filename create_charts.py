import pandas as pd
import matplotlib.pyplot as plt

# Chart 1: Daily OTD Trend
df = pd.read_csv('output/02_daily_kpi_trend.csv')
plt.figure(figsize=(10, 4))
plt.plot(df['purchase_date'], df['daily_otd_pct'], marker='o', color='#2196F3')
plt.axhline(y=100, color='red', linestyle='--', alpha=0.5)
plt.title('Daily On-Time Delivery Rate - August 2018')
plt.xlabel('Date')
plt.ylabel('OTD %')
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig('visualizations/daily_trend.png', dpi=150)
plt.close()

# Chart 2: Delay Rate by State (Top 10)
df = pd.read_csv('output/03_root_cause_region.csv').head(10)
plt.figure(figsize=(10, 5))
plt.barh(df['customer_state'], df['delay_rate_pct'], color='#FF5722')
plt.title('Delay Rate by Customer State - August 2018')
plt.xlabel('Delay Rate %')
plt.gca().invert_yaxis()
plt.tight_layout()
plt.savefig('visualizations/region_delays.png', dpi=150)
plt.close()

# Chart 3: Delay Rate by Product Category
df = pd.read_csv('output/04_root_cause_product_category.csv').head(10)
plt.figure(figsize=(10, 5))
plt.barh(df['product_category_name'], df['delay_rate_pct'], color='#4CAF50')
plt.title('Delay Rate by Product Category - August 2018')
plt.xlabel('Delay Rate %')
plt.gca().invert_yaxis()
plt.tight_layout()
plt.savefig('visualizations/category_delays.png', dpi=150)
plt.close()

print("Charts saved in visualizations/")