# Fintech dataset validation summary

## Data checks
- Deployment records: 160
- Distinct deployment IDs: 160
- Missing required values: 0 (generated dataset)
- Duplicate deployment IDs: 0 (generated IDs are sequential)
- Activated records: 112
- Pending records: 48
- Activation rate: 70.00%
- Monthly target rows: 128
- Total synthetic monthly target units: 1525
- Actual deployment count / target units: 160 / 1,525
- Overall target achievement: 10.49%

## Monthly deployment counts
- 2026-01: 20
- 2026-02: 20
- 2026-03: 20
- 2026-04: 20
- 2026-05: 20
- 2026-06: 20
- 2026-07: 20
- 2026-08: 20

## Regional deployment counts
- Lagos Island: 64
- Lagos Mainland: 32
- Lagos West: 32
- Lagos East: 32

## Validation notes
The generated CSV has unique sequential IDs, valid dates, four defined regions, four defined teams and two allowed activation statuses. The monthly target file has one row per month-region-team combination (8 × 4 × 4 = 128 rows). The SQL query joins actuals to targets at month, region and team grain to avoid multiplying fact rows.

These checks validate the synthetic files' structure, not any live fintech operation. Dashboard values should be recalculated after importing the CSV files into PostgreSQL and refreshing Power BI.
