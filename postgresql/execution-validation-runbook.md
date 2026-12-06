# PostgreSQL Execution & Validation Runbook

## Execution status

The SQL files in this repository have been reviewed for their intended table and column names. They have **not yet been executed on a PostgreSQL server** in the current working environment. This runbook provides repeatable commands for running the scripts and recording genuine PostgreSQL results. Do not describe these checks as passed until the commands have been run against PostgreSQL.

## 1. Install and prepare PostgreSQL

Install PostgreSQL (or use an existing PostgreSQL server) and ensure the `psql` command-line client is available.

Create a dedicated database:

```sql
CREATE DATABASE portfolio_analytics;
```

Connect:

```bash
psql -U postgres -d portfolio_analytics
```

In the commands below, replace `/absolute/path/to/repository` with the local path where you downloaded this GitHub repository.

## 2. Fintech Deployment & Sales Intelligence

Run the schema:

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/fintech-deployment-sales-intelligence/sql/schema.sql
```

Import the CSV files (run inside psql; use absolute file paths):

```sql
\copy deployments(deployment_id,deployment_date,region,sales_team,activation_status) FROM '/absolute/path/to/repository/projects/fintech-deployment-sales-intelligence/data/deployments.csv' WITH (FORMAT csv, HEADER true);
\copy monthly_targets(target_month,region,sales_team,monthly_target) FROM '/absolute/path/to/repository/projects/fintech-deployment-sales-intelligence/data/monthly_targets.csv' WITH (FORMAT csv, HEADER true);
```

Run analysis and quality checks:

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/fintech-deployment-sales-intelligence/sql/deployment_analysis.sql
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/fintech-deployment-sales-intelligence/sql/data_quality_checks.sql
```

Expected baseline row counts from the published synthetic CSVs: **160 deployments** and **128 monthly target rows**. Duplicate-ID, missing-required-field and duplicate-target-grain checks should return zero rows or zero missing-field count. Verify activation values are only Activated and Pending.

## 3. Retail Sales Performance

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/retail-sales-performance/sql/schema.sql
```

Import:

```sql
\copy retail_orders(order_id,order_date,region,customer_id,product_category,product,quantity,unit_price,discount_pct) FROM '/absolute/path/to/repository/projects/retail-sales-performance/data/synthetic_retail_orders.csv' WITH (FORMAT csv, HEADER true);
```

Run:

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/retail-sales-performance/sql/retail_analysis.sql
```

Compare the executive summary with the project validation summary. Expected baseline: **600 orders**, **1,800 units sold**, **425,036.50 net revenue units**, and **708.39 average order value** (rounding to two decimals).

## 4. Fraud Detection & Risk Scoring

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/excel-vba-fraud-detection/sql/schema.sql
```

Import:

```sql
\copy transactions(transaction_id,transaction_date,amount,country,device_changed,transactions_last_hour,account_age_days,failed_attempts,known_fraud_label) FROM '/absolute/path/to/repository/projects/excel-vba-fraud-detection/data/synthetic_transactions.csv' WITH (FORMAT csv, HEADER true);
```

Run:

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/excel-vba-fraud-detection/sql/fraud_review_queries.sql
```

Expected baseline: **500 transaction rows**. Check that all rule-based risk bands are Low, Medium or High. The synthetic label is for offline evaluation only; it is not used by the scoring rule itself.

## 5. Cardiovascular Risk Analysis

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/cardiovascular-risk-analysis/sql/schema.sql
```

Import:

```sql
\copy cardiovascular_records(patient_id,age,sex,resting_bp,cholesterol,max_heart_rate,fasting_blood_sugar,exercise_angina,chest_pain_type,synthetic_heart_disease_label) FROM '/absolute/path/to/repository/projects/cardiovascular-risk-analysis/data/synthetic_cardiovascular_records.csv' WITH (FORMAT csv, HEADER true);
```

Run:

```bash
psql -U postgres -d portfolio_analytics -v ON_ERROR_STOP=1 -f projects/cardiovascular-risk-analysis/sql/analysis.sql
```

Expected baseline: **400 cardiovascular records**. The synthetic positive-label count in the source dataset is 56. This is an educational dataset and not a clinical tool.

## 6. Capture execution evidence

For each project, save:
1. The PostgreSQL version (`SELECT version();`).
2. Successful schema creation output.
3. Imported row counts.
4. Output from each analysis query.
5. Quality-check output, including any exceptions and how they were resolved.

Suggested evidence table:

| Project | Expected rows | Actual rows | SQL executed? | Exceptions |
|---|---:|---:|---|---|
| Fintech deployments | 160 | Pending | Not yet run | Pending |
| Monthly targets | 128 | Pending | Not yet run | Pending |
| Retail orders | 600 | Pending | Not yet run | Pending |
| Fraud transactions | 500 | Pending | Not yet run | Pending |
| Cardiovascular records | 400 | Pending | Not yet run | Pending |

Only replace Pending with observed results after running the scripts in PostgreSQL.
