# PostgreSQL execution on Android using Neon

This guide is designed for the portfolio owner using an Android phone.

## 1. Create the database
Create a free Neon project, open its SQL Editor, and use the default database.

## 2. Create the tables
Open [portfolio-schema.sql](./portfolio-schema.sql), copy its full contents, paste into Neon SQL Editor, and run. A successful run should create the `portfolio` schema and five tables.

## 3. Import the CSV files
Download the five CSVs from the project folders in this repository:
- `projects/fintech-deployment-sales-intelligence/data/deployments.csv`
- `projects/fintech-deployment-sales-intelligence/data/monthly_targets.csv`
- `projects/excel-vba-fraud-detection/data/synthetic_transactions.csv`
- `projects/cardiovascular-risk-analysis/data/synthetic_cardiovascular_records.csv`
- `projects/retail-sales-performance/data/synthetic_retail_orders.csv`

Use the Neon table import / CSV import feature if available in your console. Import each CSV into its matching table in the `portfolio` schema. Keep the CSV header row and map columns in their existing order. If the mobile interface does not expose CSV import, use Neon Console in your browser's desktop-site mode or complete the import later from a computer. Do not paste database credentials into chat.

## 4. Run validation
Open [portfolio-validation.sql](./portfolio-validation.sql), copy it into the SQL Editor and run it after the imports. Expected row counts:
- deployments: 160
- monthly_targets: 128
- transactions: 500
- cardiovascular_records: 400
- retail_orders: 600

Duplicate-check queries should return no rows. Null-check counts should be zero. Compare actual results with the expected counts and save screenshots of the SQL Editor results as evidence.

## 5. Run the project analysis
Then run the original analysis scripts in each project's `sql` folder. They provide the project-specific analysis queries.

## Important
The schema and validation scripts are prepared, not yet executed against your Neon database. Do not describe PostgreSQL runtime validation as complete until you have run the scripts and captured the actual result grids.
