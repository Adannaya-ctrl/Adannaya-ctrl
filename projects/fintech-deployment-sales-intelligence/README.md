# Fintech Deployment & Sales Intelligence

## Project overview

This case study demonstrates how a fintech operations team could use structured data to monitor POS deployment activity, evaluate regional performance and identify operational gaps.

**Tools:** Excel, PostgreSQL, Power BI  
**Dataset:** Synthetic demonstration data created for this portfolio.

## Business questions

1. How does POS deployment volume change over time?
2. Which regions and sales teams contribute most to deployment?
3. How many deployed devices become active within the observation period?
4. Where are the largest gaps between deployment targets and actual results?
5. What operational indicators should be monitored in a weekly performance review?

## Planned analysis

- Clean and validate deployment records.
- Use SQL to aggregate deployments by date, region and sales team.
- Calculate deployment achievement and activation rates.
- Identify trends and underperforming segments.
- Present results in a Power BI dashboard.

## Key measures

- **Deployment achievement:** Actual deployments / Deployment target
- **Activation rate:** Activated devices / Total deployed devices
- **Unactivated devices:** Deployed devices not yet activated
- **Period-on-period change:** (Current period - Previous period) / Previous period

## Repository contents

- `data/` — synthetic sample dataset
- `sql/` — PostgreSQL analysis queries
- `documentation/` — data dictionary and assumptions
- `power-bi/` — dashboard build notes and DAX measure ideas

## Important data note

All records in this case study are synthetic and created for portfolio demonstration. They do not represent actual OPay records, merchant information, staff performance, targets or company results. The scenario is inspired by general fintech sales-operations questions, not a reproduction of confidential employer data.

## Current status

Project foundation and analysis plan created. Dashboard visuals and deeper analysis will be added as the case study develops.
