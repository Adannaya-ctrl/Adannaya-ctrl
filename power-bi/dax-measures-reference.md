# Power BI DAX Measures Reference

This companion file provides reusable measures for the four synthetic portfolio dashboards. Table and column names match the Power BI Desktop build pack. Create calculated columns where noted, then create the measures in the matching table.

> All datasets are synthetic. These measures demonstrate analytical implementation and do not represent real business, customer, patient or transaction outcomes.

---

## 1. Fintech deployment operations

Tables: `Deployments`, `MonthlyTargets`. Use shared dimensions for month, region and sales team as described in [desktop-build-pack.md](./desktop-build-pack.md).

```dax
Total Deployments =
COUNTROWS(Deployments)

Activated POS =
CALCULATE(
    [Total Deployments],
    Deployments[activation_status] = "Activated"
)

Pending POS =
CALCULATE(
    [Total Deployments],
    Deployments[activation_status] = "Pending"
)

Activation Rate =
DIVIDE([Activated POS], [Total Deployments], 0)

Total Target =
SUM(MonthlyTargets[monthly_target])

Target Achievement % =
DIVIDE([Total Deployments], [Total Target], 0)

Deployment Gap =
[Total Deployments] - [Total Target]

Pending Rate =
DIVIDE([Pending POS], [Total Deployments], 0)
```

**Interpretation:** Target Achievement % compares deployment count with the target in the current filter context. It is meaningful only when shared dimensions filter both fact tables consistently. Deployment Gap below zero indicates a shortfall.

## 2. Retail sales performance

Table: `RetailOrders`. Assumes `quantity`, `unit_price` and `discount_pct` are numeric and discount is stored as a percentage from 0 to 100.

```dax
Total Orders =
DISTINCTCOUNT(RetailOrders[order_id])

Units Sold =
SUM(RetailOrders[quantity])

Gross Sales =
SUMX(
    RetailOrders,
    RetailOrders[quantity] * RetailOrders[unit_price]
)

Discount Value =
SUMX(
    RetailOrders,
    RetailOrders[quantity] * RetailOrders[unit_price]
        * DIVIDE(RetailOrders[discount_pct], 100, 0)
)

Net Revenue =
[Gross Sales] - [Discount Value]

Average Order Value =
DIVIDE([Net Revenue], [Total Orders], 0)

Revenue per Unit =
DIVIDE([Net Revenue], [Units Sold], 0)

Unique Customers =
DISTINCTCOUNT(RetailOrders[customer_id])

Average Discount % =
AVERAGE(RetailOrders[discount_pct])
```

## 3. Fraud detection and review prioritisation

Table: `Transactions`. Create the calculated columns below. The score is a transparent rule-based indicator; it is not a probability of fraud.

```dax
Risk Score =
IF(Transactions[amount] >= 1000, 25, 0)
    + IF(Transactions[transactions_last_hour] >= 5, 20, 0)
    + IF(UPPER(Transactions[device_changed]) = "YES", 20, 0)
    + IF(Transactions[account_age_days] < 30, 15, 0)
    + IF(Transactions[failed_attempts] >= 3, 20, 0)

Risk Band =
SWITCH(
    TRUE(),
    Transactions[Risk Score] >= 60, "High",
    Transactions[Risk Score] >= 30, "Medium",
    "Low"
)
```

Measures:

```dax
Transaction Count =
COUNTROWS(Transactions)

Transaction Value =
SUM(Transactions[amount])

High Risk Count =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] = "High"
)

High Risk Value =
CALCULATE(
    [Transaction Value],
    Transactions[Risk Band] = "High"
)

True Positive =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] = "High",
    Transactions[known_fraud_label] = 1
)

False Positive =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] = "High",
    Transactions[known_fraud_label] = 0
)

False Negative =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] <> "High",
    Transactions[known_fraud_label] = 1
)

True Negative =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] <> "High",
    Transactions[known_fraud_label] = 0
)

Precision =
DIVIDE([True Positive], [True Positive] + [False Positive], 0)

Recall =
DIVIDE([True Positive], [True Positive] + [False Negative], 0)

Specificity =
DIVIDE([True Negative], [True Negative] + [False Positive], 0)

F1 Score =
DIVIDE(
    2 * [Precision] * [Recall],
    [Precision] + [Recall],
    0
)

Accuracy =
DIVIDE(
    [True Positive] + [True Negative],
    [Transaction Count],
    0
)
```

Format Precision, Recall, Specificity, F1 Score and Accuracy as percentages. For an overall model evaluation page, do not place a Risk Band slicer that filters the confusion-matrix measures: evaluate all transactions together. A separate review-queue page can use the Risk Band slicer to inspect selected alerts.

## 4. Cardiovascular indicator exploration

Table: `CardiovascularRecords`.

```dax
Record Count =
COUNTROWS(CardiovascularRecords)

Synthetic Positive Labels =
CALCULATE(
    [Record Count],
    CardiovascularRecords[synthetic_heart_disease_label] = 1
)

Synthetic Positive Label Rate =
DIVIDE([Synthetic Positive Labels], [Record Count], 0)

Average Age =
AVERAGE(CardiovascularRecords[age])

Average Resting BP =
AVERAGE(CardiovascularRecords[resting_bp])

Average Cholesterol =
AVERAGE(CardiovascularRecords[cholesterol])

Average Maximum Heart Rate =
AVERAGE(CardiovascularRecords[max_heart_rate])
```

Optional calculated column for cohort visuals:

```dax
Age Group =
SWITCH(
    TRUE(),
    CardiovascularRecords[age] < 40, "Under 40",
    CardiovascularRecords[age] < 60, "40–59",
    "60+"
)
```

**Safety and interpretation:** The dataset and label are synthetic and are not clinically validated. This report is for educational data exploration only—not diagnosis, screening, treatment or individual medical decisions.

---

## Formatting and report QA

- Format rates as percentages with one decimal place.
- Format revenue and transaction value as currency only when the chosen currency is clearly identified. The retail source values are synthetic units; do not imply they are actual Nigerian naira.
- Use whole numbers for counts and units.
- Validate totals against the project CSV row counts and SQL validation scripts.
- Test every slicer against each visual it is intended to control.
- Keep fraud model evaluation separate from the filtered operational review queue.
- Label every report page and screenshot as synthetic demonstration data.
