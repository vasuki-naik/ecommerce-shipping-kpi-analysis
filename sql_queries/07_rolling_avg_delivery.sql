-- 07_rolling_avg_delivery.sql
-- 7-day rolling average of delivery days by state (Window Function)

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
  AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
  AND c.customer_state IN ('SP', 'RJ', 'MG', 'MS')
GROUP BY c.customer_state, DATE(o.order_purchase_timestamp)
ORDER BY c.customer_state, order_date;