# Power BI dashboard build guide

## Model tables
Load `synthetic_retail_orders.csv` as `RetailOrders`. Create a calendar table and relate it to `RetailOrders[order_date]`. For a larger model, separate product, customer and region dimensions.

## DAX measures

```dax
Total Orders =
DISTINCTCOUNT(RetailOrders[order_id])

Units Sold =
SUM(RetailOrders[quantity])

Net Revenue =
SUMX(
    RetailOrders,
    RetailOrders[quantity] *
    RetailOrders[unit_price] *
    (1 - RetailOrders[discount_pct] / 100)
)

Average Order Value =
DIVIDE([Net Revenue], [Total Orders], 0)

Revenue per Unit =
DIVIDE([Net Revenue], [Units Sold], 0)
```

## Suggested report pages

### 1. Executive overview
- KPI cards: Net Revenue, Total Orders, Units Sold, Average Order Value
- Line chart: monthly net revenue
- Bar chart: revenue by region
- Bar chart: revenue by category

### 2. Product performance
- Category and product revenue ranking
- Units sold by product
- Discount percentage versus net revenue

### 3. Customer and geography
- Revenue by region
- Top customers by net revenue
- Orders and average order value by region

## Design and quality checks
- Format revenue consistently as currency and percentages as percentages.
- Confirm the report total matches the SQL result.
- Confirm category and regional totals sum to the overall revenue.
- Label all pages and visuals as synthetic demonstration data.
- Do not present this preview as an exported Power BI report.
