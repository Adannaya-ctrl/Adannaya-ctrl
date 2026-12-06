-- Optional PostgreSQL analysis for the synthetic fraud review dataset.
-- Table name: transactions
-- known_fraud_label is used only for offline evaluation.

-- 1. Risk indicators by synthetic label
SELECT known_fraud_label,
       COUNT(*) AS transaction_count,
       ROUND(AVG(amount), 2) AS average_amount,
       ROUND(AVG(transactions_last_hour), 2) AS avg_velocity,
       ROUND(AVG(failed_attempts), 2) AS avg_failed_attempts
FROM transactions
GROUP BY known_fraud_label;

-- 2. Review queue summary using the same rule thresholds
WITH scored AS (
    SELECT *,
        (CASE WHEN amount >= 1000 THEN 25 ELSE 0 END) +
        (CASE WHEN transactions_last_hour >= 5 THEN 20 ELSE 0 END) +
        (CASE WHEN UPPER(device_changed) = 'YES' THEN 20 ELSE 0 END) +
        (CASE WHEN account_age_days < 30 THEN 15 ELSE 0 END) +
        (CASE WHEN failed_attempts >= 3 THEN 20 ELSE 0 END) AS risk_score
    FROM transactions
)
SELECT CASE
           WHEN risk_score >= 60 THEN 'High'
           WHEN risk_score >= 30 THEN 'Medium'
           ELSE 'Low'
       END AS risk_band,
       COUNT(*) AS transaction_count,
       SUM(amount) AS transaction_value
FROM scored
GROUP BY 1
ORDER BY 1;

-- 3. Confusion matrix for High-risk rule alerts vs synthetic label
WITH scored AS (
    SELECT *,
        (CASE WHEN amount >= 1000 THEN 25 ELSE 0 END) +
        (CASE WHEN transactions_last_hour >= 5 THEN 20 ELSE 0 END) +
        (CASE WHEN UPPER(device_changed) = 'YES' THEN 20 ELSE 0 END) +
        (CASE WHEN account_age_days < 30 THEN 15 ELSE 0 END) +
        (CASE WHEN failed_attempts >= 3 THEN 20 ELSE 0 END) AS risk_score
    FROM transactions
)
SELECT
    known_fraud_label,
    (risk_score >= 60) AS high_risk_alert,
    COUNT(*) AS records
FROM scored
GROUP BY known_fraud_label, (risk_score >= 60)
ORDER BY known_fraud_label, high_risk_alert;
