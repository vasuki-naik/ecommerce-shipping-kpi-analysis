-- 01_kpi_summary.sql
-- Core Shipping KPIs: Current Month vs Previous Month

WITH current_month AS (
    SELECT
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
        ROUND(SUM(oi.price + oi.freight_value) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value,
        ROUND(
            100.0 * SUM(CASE WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 1 ELSE 0 END) 
            / COUNT(DISTINCT o.order_id), 1
        ) AS on_time_delivery_pct
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
      AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
),
previous_month AS (
    SELECT
        ROUND(
            100.0 * SUM(CASE WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 1 ELSE 0 END) 
            / COUNT(DISTINCT o.order_id), 1
        ) AS on_time_delivery_pct
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
      AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-07'
)

SELECT
    c.total_orders,
    c.avg_delivery_days,
    c.avg_order_value,
    c.on_time_delivery_pct,
    p.on_time_delivery_pct AS prev_month_otd,
    ROUND(c.on_time_delivery_pct - p.on_time_delivery_pct, 1) AS otd_change_pts
FROM current_month c, previous_month p;