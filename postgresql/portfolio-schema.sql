-- Portfolio database schema: run once in your Neon SQL Editor.
-- Uses a dedicated schema to keep portfolio objects grouped.
CREATE SCHEMA IF NOT EXISTS portfolio;
SET search_path TO portfolio;

CREATE TABLE IF NOT EXISTS deployments (
  deployment_id INTEGER PRIMARY KEY,
  deployment_date DATE NOT NULL,
  region TEXT NOT NULL,
  sales_team TEXT NOT NULL,
  activation_status TEXT NOT NULL CHECK (activation_status IN ('Activated','Pending'))
);
CREATE TABLE IF NOT EXISTS monthly_targets (
  target_month DATE NOT NULL,
  region TEXT NOT NULL,
  sales_team TEXT NOT NULL,
  monthly_target INTEGER NOT NULL CHECK (monthly_target >= 0),
  PRIMARY KEY (target_month, region, sales_team)
);
CREATE TABLE IF NOT EXISTS transactions (
  transaction_id TEXT PRIMARY KEY,
  transaction_date TIMESTAMP NOT NULL,
  amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
  country TEXT NOT NULL,
  device_changed TEXT NOT NULL CHECK (device_changed IN ('Yes','No')),
  transactions_last_hour INTEGER NOT NULL CHECK (transactions_last_hour >= 0),
  account_age_days INTEGER NOT NULL CHECK (account_age_days >= 0),
  failed_attempts INTEGER NOT NULL CHECK (failed_attempts >= 0),
  known_fraud_label INTEGER NOT NULL CHECK (known_fraud_label IN (0,1))
);
CREATE TABLE IF NOT EXISTS cardiovascular_records (
  patient_id TEXT PRIMARY KEY,
  age INTEGER NOT NULL,
  sex TEXT NOT NULL,
  resting_bp INTEGER NOT NULL,
  cholesterol INTEGER NOT NULL,
  max_heart_rate INTEGER NOT NULL,
  fasting_blood_sugar TEXT NOT NULL,
  exercise_angina TEXT NOT NULL,
  chest_pain_type TEXT NOT NULL,
  synthetic_heart_disease_label INTEGER NOT NULL CHECK (synthetic_heart_disease_label IN (0,1))
);
CREATE TABLE IF NOT EXISTS retail_orders (
  order_id TEXT PRIMARY KEY,
  order_date DATE NOT NULL,
  region TEXT NOT NULL,
  customer_id TEXT NOT NULL,
  product_category TEXT NOT NULL,
  product TEXT NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
  discount_pct NUMERIC(5,2) NOT NULL CHECK (discount_pct BETWEEN 0 AND 100)
);
