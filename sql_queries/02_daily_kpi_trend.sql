-- 02_daily_kpi_trend.sql
-- Daily On-Time Delivery Rate for Current Month

SELECT
    DATE(o.order_purchase_timestamp) AS purchase_date,
    COUNT(DISTINCT o.order_id) AS orders_shipped,
    ROUND(
        100.0 * SUM(CASE WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 1 ELSE 0 END) 
        / COUNT(DISTINCT o.order_id), 1
    ) AS daily_otd_pct
FROM orders o
WHERE o.order_status = 'delivered'
  AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
GROUP BY DATE(o.order_purchase_timestamp)
ORDER BY purchase_date;