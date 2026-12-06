CREATE TABLE IF NOT EXISTS transactions (
    transaction_id TEXT PRIMARY KEY,
    transaction_date TIMESTAMP NOT NULL,
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    country TEXT NOT NULL,
    device_changed TEXT NOT NULL CHECK (device_changed IN ('Yes', 'No')),
    transactions_last_hour INTEGER NOT NULL CHECK (transactions_last_hour >= 0),
    account_age_days INTEGER NOT NULL CHECK (account_age_days >= 0),
    failed_attempts INTEGER NOT NULL CHECK (failed_attempts >= 0),
    known_fraud_label INTEGER NOT NULL CHECK (known_fraud_label IN (0, 1))
);
