-- 06_impact_estimation.sql
-- Quantifies how much fixing top regions/categories would improve OTD

WITH total_delayed AS (
    SELECT COUNT(DISTINCT o.order_id) AS total_delayed_orders
    FROM orders o
    WHERE o.order_status = 'delivered'
      AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
      AND o.order_delivered_customer_date > o.order_estimated_delivery_date
),
sp_delays AS (
    SELECT COUNT(DISTINCT o.order_id) AS sp_delayed
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
      AND o.order_delivered_customer_date > o.order_estimated_delivery_date
      AND c.customer_state = 'SP'
),
top_category_delays AS (
    SELECT COUNT(DISTINCT o.order_id) AS category_delayed
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
      AND strftime('%Y-%m', o.order_purchase_timestamp) = '2018-08'
      AND o.order_delivered_customer_date > o.order_estimated_delivery_date
      AND p.product_category_name IN ('alimentos', 'construcao_ferramentas_iluminacao', 
           'construcao_ferramentas_construcao', 'malas_acessorios', 'papelaria', 
           'brinquedos', 'eletrodomesticos', 'utilidades_domesticas')
)

SELECT
    t.total_delayed_orders,
    s.sp_delayed,
    ROUND(100.0 * s.sp_delayed / t.total_delayed_orders, 1) AS sp_pct_of_delays,
    c.category_delayed,
    ROUND(100.0 * c.category_delayed / t.total_delayed_orders, 1) AS top_categories_pct_of_delays,
    ROUND(100.0 * (s.sp_delayed + c.category_delayed) / t.total_delayed_orders, 1) AS combined_pct
FROM total_delayed t, sp_delays s, top_category_delays c;