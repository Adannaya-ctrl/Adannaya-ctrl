-- Run after importing deployments and monthly_targets.

-- Check row counts
SELECT COUNT(*) AS deployment_rows FROM deployments;
SELECT COUNT(*) AS target_rows FROM monthly_targets;

-- Check duplicate deployment IDs
SELECT deployment_id, COUNT(*)
FROM deployments
GROUP BY deployment_id
HAVING COUNT(*) > 1;

-- Check required deployment fields
SELECT COUNT(*) AS rows_with_missing_fields
FROM deployments
WHERE deployment_date IS NULL
   OR region IS NULL
   OR sales_team IS NULL
   OR activation_status IS NULL;

-- Check allowed activation values
SELECT activation_status, COUNT(*)
FROM deployments
GROUP BY activation_status;

-- Check target grain uniqueness
SELECT target_month, region, sales_team, COUNT(*)
FROM monthly_targets
GROUP BY target_month, region, sales_team
HAVING COUNT(*) > 1;
