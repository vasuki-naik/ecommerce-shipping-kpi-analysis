-- 05_root_cause_combined.sql
-- Root Cause Analysis: Combined State + Product Category

SELECT
    c.customer_state,
    p.product_category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND(
        100.0 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) 
        / COUNT(DISTINCT o.order_id), 1
    ) AS delay_rate_pct,
    ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
  AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
GROUP BY c.customer_state, p.product_category_name
HAVING COUNT(DISTINCT o.order_id) >= 20
ORDER BY delay_rate_pct DESC
LIMIT 20;