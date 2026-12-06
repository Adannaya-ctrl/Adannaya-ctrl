# Fintech Deployment & Sales Intelligence

## Project overview

This case study demonstrates how a fintech operations team could use structured data to monitor POS deployment activity, evaluate regional performance and identify operational gaps.

**Tools:** Excel, PostgreSQL, Power BI  
**Dataset:** Synthetic demonstration data created for this portfolio.

## Business questions

1. How does POS deployment volume change over time?
2. Which regions and sales teams contribute most to deployment?
3. What proportion of deployed devices are activated?
4. Where are the gaps between deployment targets and actual results?
5. What operational indicators should be monitored in a weekly performance review?

## Project assets

- [Synthetic deployment records](./data/deployments.csv)
- [Synthetic monthly targets](./data/monthly_targets.csv)
- [PostgreSQL schema](./sql/schema.sql)
- [PostgreSQL analysis queries](./sql/deployment_analysis.sql)
- [Data dictionary](./documentation/data_dictionary.md)
- [Dataset validation summary](./documentation/validation_summary.md)
- [Power BI dashboard blueprint](./power-bi/dashboard_blueprint.md)

## Dashboard preview

![Fintech deployment dashboard preview](./dashboard-preview.svg)

This is a static portfolio preview built from the synthetic sample data, not an exported Power BI screenshot or a native PBIX report.

## Key measures

- **Deployment achievement:** Actual deployments / Deployment target
- **Activation rate:** Activated devices / Total deployed devices
- **Unactivated devices:** Deployed devices not yet activated
- **Period-on-period change:** (Current period - Previous period) / Previous period

## Important data note

All records are synthetic and do not represent actual OPay records, merchant information, staff performance, targets or company results. The scenario is inspired by general fintech sales-operations questions, not a reproduction of confidential employer data.
