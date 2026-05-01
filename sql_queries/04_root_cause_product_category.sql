-- 04_root_cause_product_category.sql
-- Root Cause Analysis: Delay Rate by Product Category

SELECT
    p.product_category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND(
        100.0 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) 
        / COUNT(DISTINCT o.order_id), 1
    ) AS delay_rate_pct,
    ROUND(AVG(p.product_weight_g), 0) AS avg_product_weight_g,
    ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
  AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
GROUP BY p.product_category_name
HAVING COUNT(DISTINCT o.order_id) >= 50
ORDER BY delay_rate_pct DESC
LIMIT 15;