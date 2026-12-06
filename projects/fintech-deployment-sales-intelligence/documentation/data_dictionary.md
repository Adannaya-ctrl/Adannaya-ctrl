# Data dictionary — fintech deployment case study

The case study uses two PostgreSQL tables to keep transaction-level deployment records separate from target allocations.

## `deployments`

| Field | Type | Description |
|---|---|---|
| deployment_id | integer | Unique synthetic deployment record |
| deployment_date | date | Date of POS deployment |
| region | text | Illustrative sales region |
| sales_team | text | Illustrative sales team label |
| activation_status | text | Activated or Pending |

## `monthly_targets`

| Field | Type | Description |
|---|---|---|
| target_month | date | First day of target month |
| region | text | Illustrative sales region |
| sales_team | text | Illustrative sales team label |
| monthly_target | integer | Synthetic target allocation for the month, region and team |

## Assumptions and data grain

- All rows and labels are synthetic.
- No real merchant, employee, customer or device identifiers are used.
- `deployments` has one row per deployed device.
- `monthly_targets` has one row per month-region-team combination.
- The target table is deliberately separate to avoid repeating a monthly target on every deployment row and inflating target totals.
- Activation status is measured at the time represented in the dataset.

See `../sql/schema.sql` for the PostgreSQL table definitions.
