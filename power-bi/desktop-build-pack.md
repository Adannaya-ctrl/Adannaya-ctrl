# Power BI Desktop Build Pack

This pack turns the four static dashboard previews into buildable interactive Power BI reports. The source datasets are synthetic and must remain labelled as demonstration data.

## Before you start

1. Install **Power BI Desktop** on Windows.
2. Download the repository ZIP from GitHub, or clone the repository.
3. In Power BI Desktop, use **Home → Get data → Text/CSV** and load the CSV files listed below.
4. Rename the imported tables exactly as shown in each project section.
5. Create the measures, relationships and report pages described below.
6. Save each report as a `.pbix` file in its project folder. The PBIX files are not included in this repository yet.

---

## 1. Fintech Deployment & Sales Intelligence

**Files**
- `projects/fintech-deployment-sales-intelligence/data/deployments.csv` → table `Deployments`
- `projects/fintech-deployment-sales-intelligence/data/monthly_targets.csv` → table `MonthlyTargets`

### Model preparation

Create these calculated columns:

```dax
Deployment Month =
DATE(YEAR(Deployments[deployment_date]), MONTH(Deployments[deployment_date]), 1)
```

```dax
Target Month =
DATE(YEAR(MonthlyTargets[target_month]), MONTH(MonthlyTargets[target_month]), 1)
```

Create dimension tables:

```dax
DimMonth =
VAR AllMonths =
    DISTINCT(
        UNION(
            SELECTCOLUMNS(Deployments, "MonthStart", Deployments[Deployment Month]),
            SELECTCOLUMNS(MonthlyTargets, "MonthStart", MonthlyTargets[Target Month])
        )
    )
RETURN
    ADDCOLUMNS(
        AllMonths,
        "Year", YEAR([MonthStart]),
        "Month Name", FORMAT([MonthStart], "MMM"),
        "Year-Month", FORMAT([MonthStart], "YYYY-MM")
    )
```

```dax
DimRegion =
DISTINCT(
    UNION(
        SELECTCOLUMNS(Deployments, "Region", Deployments[region]),
        SELECTCOLUMNS(MonthlyTargets, "Region", MonthlyTargets[region])
    )
)
```

```dax
DimSalesTeam =
DISTINCT(
    UNION(
        SELECTCOLUMNS(Deployments, "Sales Team", Deployments[sales_team]),
        SELECTCOLUMNS(MonthlyTargets, "Sales Team", MonthlyTargets[sales_team])
    )
)
```

Create one-to-many, single-direction relationships:
- `DimMonth[MonthStart]` → `Deployments[Deployment Month]`
- `DimMonth[MonthStart]` → `MonthlyTargets[Target Month]`
- `DimRegion[Region]` → `Deployments[region]` and `MonthlyTargets[region]`
- `DimSalesTeam[Sales Team]` → `Deployments[sales_team]` and `MonthlyTargets[sales_team]`

Do not create a direct relationship between the two fact tables. Sort `DimMonth[Year-Month]` by `DimMonth[MonthStart]`.

### Measures

```dax
Total Deployments = COUNTROWS(Deployments)

Activated POS =
CALCULATE([Total Deployments], Deployments[activation_status] = "Activated")

Pending POS =
CALCULATE([Total Deployments], Deployments[activation_status] = "Pending")

Activation Rate =
DIVIDE([Activated POS], [Total Deployments], 0)

Total Target = SUM(MonthlyTargets[monthly_target])

Target Achievement % =
DIVIDE([Total Deployments], [Total Target], 0)

Deployment Gap =
[Total Deployments] - [Total Target]
```

Format Activation Rate and Target Achievement % as percentages.

### Report pages

**Page 1 — Executive Overview**
- Cards: Total Deployments, Activated POS, Pending POS, Activation Rate, Target Achievement %
- Line chart: Total Deployments by DimMonth[Year-Month]
- Clustered bar: Total Deployments by DimRegion[Region]
- Donut: Deployments by activation_status
- Slicers: Year-Month, Region, Sales Team

**Page 2 — Team & Target Performance**
- Matrix: Region → Sales Team; values Total Deployments, Total Target, Target Achievement %, Deployment Gap
- Clustered column: Actual deployments vs target by sales team
- Line chart: monthly target achievement
- Slicers: Year-Month and Region

**Important:** The target measure is meaningful only when the shared month, region and sales-team dimensions filter both fact tables. The model above provides that shared filter path.

---

## 2. Retail Sales Performance

**File:** `projects/retail-sales-performance/data/synthetic_retail_orders.csv` → table `RetailOrders`

Create a calendar table:

```dax
Calendar =
ADDCOLUMNS(
    CALENDAR(MIN(RetailOrders[order_date]), MAX(RetailOrders[order_date])),
    "Year", YEAR([Date]),
    "Month Number", MONTH([Date]),
    "Month", FORMAT([Date], "MMM"),
    "Year-Month", FORMAT([Date], "YYYY-MM")
)
```

Relate `Calendar[Date]` (one) to `RetailOrders[order_date]` (many). Sort Calendar[Month] by Calendar[Month Number] and Year-Month by Date.

### Measures

```dax
Total Orders = DISTINCTCOUNT(RetailOrders[order_id])

Units Sold = SUM(RetailOrders[quantity])

Gross Sales =
SUMX(RetailOrders, RetailOrders[quantity] * RetailOrders[unit_price])

Discount Value =
SUMX(
    RetailOrders,
    RetailOrders[quantity] * RetailOrders[unit_price] *
    RetailOrders[discount_pct] / 100
)

Net Revenue = [Gross Sales] - [Discount Value]

Average Order Value = DIVIDE([Net Revenue], [Total Orders], 0)

Revenue per Unit = DIVIDE([Net Revenue], [Units Sold], 0)

Unique Customers = DISTINCTCOUNT(RetailOrders[customer_id])
```

### Report pages

**Page 1 — Executive Overview**
- KPI cards: Net Revenue, Total Orders, Units Sold, Average Order Value
- Line chart: Net Revenue by Calendar[Year-Month]
- Bar charts: Net Revenue by region and product_category
- Slicers: Year, Region, Product Category

**Page 2 — Product Performance**
- Bar chart: Net Revenue by product
- Column chart: Units Sold by product_category
- Scatter chart: Gross Sales vs Discount Value by product
- Table: Product, Category, Units Sold, Net Revenue

**Page 3 — Customer & Geography**
- Bar chart: Net Revenue by region
- Table: Customer ID, Total Orders, Net Revenue
- Cards: Unique Customers, Revenue per Unit

---

## 3. Fraud Detection & Risk Scoring

**File:** `projects/excel-vba-fraud-detection/data/synthetic_transactions.csv` → table `Transactions`

Create a calculated column that mirrors the published transparent rules-based score:

```dax
Risk Score =
IF(Transactions[amount] >= 1000, 25, 0) +
IF(Transactions[transactions_last_hour] >= 5, 20, 0) +
IF(UPPER(Transactions[device_changed]) = "YES", 20, 0) +
IF(Transactions[account_age_days] < 30, 15, 0) +
IF(Transactions[failed_attempts] >= 3, 20, 0)
```

```dax
Risk Band =
SWITCH(
    TRUE(),
    Transactions[Risk Score] >= 60, "High",
    Transactions[Risk Score] >= 30, "Medium",
    "Low"
)
```

### Measures

```dax
Transaction Count = COUNTROWS(Transactions)

Transaction Value = SUM(Transactions[amount])

High Risk Count =
CALCULATE([Transaction Count], Transactions[Risk Band] = "High")

High Risk Value =
CALCULATE([Transaction Value], Transactions[Risk Band] = "High")

Synthetic Positive Labels =
CALCULATE([Transaction Count], Transactions[known_fraud_label] = 1)

High Risk Alerts Correct =
CALCULATE(
    [Transaction Count],
    Transactions[Risk Band] = "High",
    Transactions[known_fraud_label] = 1
)
```

### Report pages

**Page 1 — Risk Overview**
- KPI cards: Transaction Count, Transaction Value, High Risk Count, High Risk Value
- Donut: transaction count by Risk Band
- Column chart: risk band by country
- Line chart: transaction count by transaction date
- Slicers: Risk Band, Country, Date

**Page 2 — Review & Model Evaluation**
- Table: Transaction ID, Date, Amount, Risk Score, Risk Band, Device Changed, Failed Attempts
- Matrix: known_fraud_label by Risk Band
- Bar chart: average transaction amount by Risk Band

The synthetic label is for offline educational evaluation only. The score is a triage rule, not a probability of fraud and not proof of wrongdoing.

---

## 4. Cardiovascular Risk Analysis

**File:** `projects/cardiovascular-risk-analysis/data/synthetic_cardiovascular_records.csv` → table `CardiovascularRecords`

### Measures

```dax
Record Count = COUNTROWS(CardiovascularRecords)

Synthetic Positive Labels =
CALCULATE(
    [Record Count],
    CardiovascularRecords[synthetic_heart_disease_label] = 1
)

Synthetic Positive Label Rate =
DIVIDE([Synthetic Positive Labels], [Record Count], 0)

Average Age = AVERAGE(CardiovascularRecords[age])

Average Resting BP = AVERAGE(CardiovascularRecords[resting_bp])

Average Cholesterol = AVERAGE(CardiovascularRecords[cholesterol])

Average Maximum Heart Rate =
AVERAGE(CardiovascularRecords[max_heart_rate])
```

### Report pages

**Page 1 — Cohort Overview**
- KPI cards: Record Count, Synthetic Positive Labels, Synthetic Positive Label Rate, Average Age
- Bar chart: record count by chest_pain_type
- Column chart: synthetic label distribution
- Slicers: Sex, Chest Pain Type, Exercise Angina

**Page 2 — Indicator Exploration**
- Scatter chart: age vs cholesterol, legend by synthetic label
- Bar chart: average resting BP by chest_pain_type
- Bar chart: average maximum heart rate by exercise_angina
- Table: age, resting_bp, cholesterol, max_heart_rate, synthetic label

This is a synthetic educational dataset. It is not clinically validated and must not be used for diagnosis, screening, treatment or individual medical decisions.

---

## Final report QA checklist

For each PBIX:
- [ ] Confirm all CSV rows loaded and column data types are correct.
- [ ] Confirm relationships are one-to-many and active where specified.
- [ ] Confirm slicers filter every relevant visual.
- [ ] Confirm no accidental many-to-many or bidirectional relationships.
- [ ] Reconcile key totals against each project's validation summary and SQL outputs.
- [ ] Add a visible note: "Synthetic demonstration dataset — not real customer, merchant, patient or transaction data."
- [ ] Save the PBIX in the corresponding project folder.
- [ ] Capture genuine screenshots from Power BI Desktop and replace the static preview only after the PBIX has been built and checked.
