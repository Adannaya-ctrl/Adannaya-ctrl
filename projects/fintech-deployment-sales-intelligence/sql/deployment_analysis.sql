-- Fintech Deployment & Sales Intelligence
-- PostgreSQL analysis queries for the synthetic portfolio dataset.
-- Load deployments.csv into deployments and monthly_targets.csv into monthly_targets.

-- 1. Deployment volume by region
SELECT region, COUNT(*) AS total_deployments
FROM deployments
GROUP BY region
ORDER BY total_deployments DESC;

-- 2. Monthly deployment trend
SELECT DATE_TRUNC('month', deployment_date)::date AS deployment_month,
       COUNT(*) AS total_deployments
FROM deployments
GROUP BY 1
ORDER BY 1;

-- 3. Activation rate by region
SELECT region,
       COUNT(*) AS deployed_devices,
       COUNT(*) FILTER (WHERE activation_status = 'Activated') AS activated_devices,
       ROUND(100.0 * COUNT(*) FILTER (WHERE activation_status = 'Activated')
             / NULLIF(COUNT(*), 0), 2) AS activation_rate_pct
FROM deployments
GROUP BY region
ORDER BY activation_rate_pct DESC;

-- 4. Monthly target achievement by region and sales team
WITH actuals AS (
    SELECT DATE_TRUNC('month', deployment_date)::date AS target_month,
           region, sales_team, COUNT(*) AS actual_deployments
    FROM deployments
    GROUP BY 1, 2, 3
)
SELECT t.target_month, t.region, t.sales_team,
       COALESCE(a.actual_deployments, 0) AS actual_deployments,
       t.monthly_target,
       ROUND(100.0 * COALESCE(a.actual_deployments, 0)
             / NULLIF(t.monthly_target, 0), 2) AS achievement_pct
FROM monthly_targets t
LEFT JOIN actuals a
  ON a.target_month = t.target_month
 AND a.region = t.region
 AND a.sales_team = t.sales_team
ORDER BY t.target_month, t.region, t.sales_team;

-- 5. Daily deployment activity
SELECT deployment_date, COUNT(*) AS daily_deployments
FROM deployments
GROUP BY deployment_date
ORDER BY deployment_date;
