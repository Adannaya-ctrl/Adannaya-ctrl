# Dataset files

Both CSV files in this folder are **synthetic demonstration data** created for this portfolio.

- `deployments.csv`: 160 fictional POS deployment records across illustrative regions and sales teams, dated January–August 2026.
- `monthly_targets.csv`: fictional monthly deployment targets by region and sales team for the same period.

These records are not sourced from OPay or any real employer. They contain no real merchant, employee, customer or device information.

## Loading the data

1. Run `../sql/schema.sql` in PostgreSQL.
2. Import `deployments.csv` into the `deployments` table.
3. Import `monthly_targets.csv` into the `monthly_targets` table.
4. Run the analysis queries in `../sql/deployment_analysis.sql`.

The sample is intentionally compact and is intended for learning, query practice and dashboard prototyping. It is not a representation of actual business performance.
