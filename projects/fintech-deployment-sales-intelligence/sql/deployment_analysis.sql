-- Fintech Deployment & Sales Intelligence
-- PostgreSQL analysis starter queries
-- Dataset: synthetic portfolio demonstration data

-- 1. Total deployments by region
SELECT
    region,
    COUNT(*) AS total_deployments
FROM deployments
GROUP BY region
ORDER BY total_deployments DESC;

-- 2. Monthly deployment trend
SELECT
    DATE_TRUNC('month', deployment_date)::date AS deployment_month,
    COUNT(*) AS total_deployments
FROM deployments
GROUP BY 1
ORDER BY 1;

-- 3. Deployment and activation summary by region
SELECT
    region,
    COUNT(*) AS deployed_devices,
    COUNT(*) FILTER (WHERE activation_status = 'Activated') AS activated_devices,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE activation_status = 'Activated')
        / NULLIF(COUNT(*), 0),
        2
    ) AS activation_rate_pct
FROM deployments
GROUP BY region
ORDER BY activation_rate_pct DESC;

-- 4. Sales-team performance
-- This simplified example assumes target is recorded at the same grain
-- as each deployment row. A production model should use a separate
-- target table at the correct reporting grain.
SELECT
    sales_team,
    COUNT(*) AS actual_deployments,
    SUM(deployment_target) AS recorded_target,
    ROUND(
        100.0 * COUNT(*) / NULLIF(SUM(deployment_target), 0),
        2
    ) AS target_achievement_pct
FROM deployments
GROUP BY sales_team
ORDER BY target_achievement_pct DESC;

-- 5. Daily deployment activity
SELECT
    deployment_date,
    COUNT(*) AS daily_deployments
FROM deployments
GROUP BY deployment_date
ORDER BY deployment_date;
