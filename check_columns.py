import sqlite3

conn = sqlite3.connect('shipping_analysis.db')

tables = ['orders', 'customers', 'order_items', 'order_payments', 'order_reviews', 'products', 'sellers', 'geolocation']

for table in tables:
    print(f"\n===== {table.upper()} =====")
    cursor = conn.execute(f"SELECT * FROM [{table}] LIMIT 1")
    columns = [desc[0] for desc in cursor.description]
    print(columns)
    row = cursor.fetchone()
    if row:
        print(row[:5])

conn.close()