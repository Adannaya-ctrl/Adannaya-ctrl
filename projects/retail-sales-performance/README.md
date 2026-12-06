# Retail Sales Performance Analysis

## Project overview

A business intelligence case study using synthetic retail transaction data to understand revenue patterns, product performance, customer behaviour and regional contribution.

**Tools:** PostgreSQL, Power BI.  
**Dataset:** 600 fictional order records generated for this portfolio.

## Business questions

1. What are total sales and order volumes?
2. Which products and categories contribute most to revenue?
3. Which regions generate the highest sales?
4. What is the average order value?
5. Which patterns could inform commercial planning?

## Project assets

- [Synthetic retail orders](./data/synthetic_retail_orders.csv)
- [PostgreSQL analysis queries](./sql/retail_analysis.sql)
- [Data dictionary and dashboard guide](./documentation/data_dictionary_dashboard_guide.md)
- [Validation summary](./documentation/validation_summary.md)

## Dashboard preview

![Retail sales dashboard preview](./dashboard-preview.svg)

This is a static portfolio preview built from the synthetic sample data, not an exported Power BI screenshot or a native PBIX report.

## Example metrics

- Total net revenue
- Number of orders
- Units sold
- Average order value
- Revenue by product/category
- Regional revenue contribution

## Data integrity

All transaction records are synthetic. The displayed values are illustrative and do not represent a real retailer's financial results.

- [PostgreSQL schema](./sql/schema.sql)
- [Power BI dashboard build guide](./power-bi/dashboard_build_guide.md)
