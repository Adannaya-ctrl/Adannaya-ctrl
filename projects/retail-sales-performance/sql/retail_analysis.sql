-- Retail Sales Performance: PostgreSQL analysis

-- 1. Executive KPI summary
SELECT COUNT(DISTINCT order_id) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS net_revenue,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0))
             / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_order_value
FROM retail_orders;

-- 2. Monthly revenue trend
SELECT DATE_TRUNC('month', order_date)::date AS sales_month,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS net_revenue
FROM retail_orders
GROUP BY 1
ORDER BY 1;

-- 3. Category contribution
SELECT product_category,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS net_revenue,
       SUM(quantity) AS units_sold
FROM retail_orders
GROUP BY product_category
ORDER BY net_revenue DESC;

-- 4. Regional performance
SELECT region,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS net_revenue
FROM retail_orders
GROUP BY region
ORDER BY net_revenue DESC;

-- 5. Customer value
SELECT customer_id,
       COUNT(DISTINCT order_id) AS order_count,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS customer_revenue
FROM retail_orders
GROUP BY customer_id
ORDER BY customer_revenue DESC
LIMIT 20;
