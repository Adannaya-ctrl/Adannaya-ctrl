# Data dictionary — deployment case study

The planned `deployments` table uses the following fields:

| Field | Type | Description |
|---|---|---|
| deployment_id | integer | Unique synthetic deployment record |
| deployment_date | date | Date of POS deployment |
| region | text | Illustrative sales region |
| sales_team | text | Illustrative sales team label |
| deployment_target | integer | Target allocation represented at record level for demonstration |
| activation_status | text | Activated or Pending |

## Assumptions

- All rows and labels will be synthetic.
- No real merchant, employee, customer or device identifiers will be used.
- The target field is a simplified teaching example; production target allocation normally requires a separate target table at the appropriate reporting grain.
- Activation status is measured at the time represented in the dataset.
