-- Portfolio validation checks. Run after importing all five CSV files.
SET search_path TO portfolio;

-- 1. Row counts: expected 160, 128, 500, 400 and 600 respectively.
SELECT 'deployments' AS dataset, COUNT(*) AS actual_rows, 160 AS expected_rows FROM deployments
UNION ALL SELECT 'monthly_targets', COUNT(*), 128 FROM monthly_targets
UNION ALL SELECT 'transactions', COUNT(*), 500 FROM transactions
UNION ALL SELECT 'cardiovascular_records', COUNT(*), 400 FROM cardiovascular_records
UNION ALL SELECT 'retail_orders', COUNT(*), 600 FROM retail_orders;

-- 2. Key uniqueness checks. Each query should return zero rows.
SELECT deployment_id, COUNT(*) FROM deployments GROUP BY deployment_id HAVING COUNT(*) > 1;
SELECT target_month, region, sales_team, COUNT(*) FROM monthly_targets GROUP BY 1,2,3 HAVING COUNT(*) > 1;
SELECT transaction_id, COUNT(*) FROM transactions GROUP BY transaction_id HAVING COUNT(*) > 1;
SELECT patient_id, COUNT(*) FROM cardiovascular_records GROUP BY patient_id HAVING COUNT(*) > 1;
SELECT order_id, COUNT(*) FROM retail_orders GROUP BY order_id HAVING COUNT(*) > 1;

-- 3. Null checks: each result should be zero.
SELECT 'deployments' AS dataset, COUNT(*) FILTER (WHERE deployment_date IS NULL OR region IS NULL OR sales_team IS NULL OR activation_status IS NULL) AS null_rows FROM deployments
UNION ALL SELECT 'monthly_targets', COUNT(*) FILTER (WHERE target_month IS NULL OR region IS NULL OR sales_team IS NULL OR monthly_target IS NULL) FROM monthly_targets
UNION ALL SELECT 'transactions', COUNT(*) FILTER (WHERE transaction_date IS NULL OR amount IS NULL OR country IS NULL OR device_changed IS NULL OR transactions_last_hour IS NULL OR account_age_days IS NULL OR failed_attempts IS NULL OR known_fraud_label IS NULL) FROM transactions
UNION ALL SELECT 'cardiovascular_records', COUNT(*) FILTER (WHERE age IS NULL OR sex IS NULL OR resting_bp IS NULL OR cholesterol IS NULL OR max_heart_rate IS NULL OR synthetic_heart_disease_label IS NULL) FROM cardiovascular_records
UNION ALL SELECT 'retail_orders', COUNT(*) FILTER (WHERE order_date IS NULL OR region IS NULL OR customer_id IS NULL OR product_category IS NULL OR product IS NULL OR quantity IS NULL OR unit_price IS NULL OR discount_pct IS NULL) FROM retail_orders;

-- 4. Business summaries for reproducibility.
SELECT activation_status, COUNT(*) AS deployments FROM deployments GROUP BY activation_status ORDER BY activation_status;
SELECT ROUND(AVG(amount),2) AS average_transaction_amount, COUNT(*) FILTER (WHERE known_fraud_label=1) AS synthetic_positive_labels FROM transactions;
SELECT synthetic_heart_disease_label, COUNT(*) AS records FROM cardiovascular_records GROUP BY 1 ORDER BY 1;
SELECT COUNT(*) AS orders, SUM(quantity) AS units_sold,
       ROUND(SUM(quantity*unit_price*(1-discount_pct/100.0)),2) AS net_revenue
FROM retail_orders;
