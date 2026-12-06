# Power BI dashboard blueprint

## Report: POS Deployment Performance

### Suggested page layout

**Top KPI cards**
- Total POS deployments
- Activated POS
- Pending activation
- Activation rate
- Target achievement (from monthly target table)

**Visuals**
1. Line chart: monthly deployment volume
2. Clustered bar chart: deployments by region
3. Bar chart: deployment volume by sales team
4. Matrix: region and sales team with actual, target and achievement %
5. Donut chart: activation status distribution

### Suggested model relationships

- Connect `deployments` to a calendar table using `deployment_date`.
- Connect `monthly_targets` to the calendar table using `target_month`.
- Use consistent region and sales-team dimensions, or create dedicated dimension tables, to filter both fact tables correctly.
- Avoid a direct many-to-many relationship between the two fact tables.

### Starter DAX measures

```dax
Total Deployments =
COUNTROWS(deployments)

Activated POS =
CALCULATE(
    [Total Deployments],
    deployments[activation_status] = "Activated"
)

Pending POS =
CALCULATE(
    [Total Deployments],
    deployments[activation_status] = "Pending"
)

Activation Rate =
DIVIDE([Activated POS], [Total Deployments], 0)

Total Target =
SUM(monthly_targets[monthly_target])

Target Achievement % =
DIVIDE([Total Deployments], [Total Target], 0)
```

**Important modelling note:** The starter measures assume the report model filters deployments and targets through shared date, region and sales-team dimensions. Configure those relationships before using the target achievement measure.

### Design guidance

Use a restrained business-intelligence style: light neutral background, dark navy headings, one primary accent colour, consistent number formats and clear chart titles. Add a subtitle stating that the dataset is synthetic.
