# Retail data dictionary and dashboard guide

`synthetic_retail_orders.csv` contains 600 fictional order lines for 2025.

| Field | Description |
|---|---|
| order_id | Unique synthetic order ID |
| order_date | Order date |
| region | Fictional sales region |
| customer_id | Synthetic customer key |
| product_category | Product category |
| product | Product name |
| quantity | Units purchased |
| unit_price | Unit selling price |
| discount_pct | Discount percentage |

Net revenue formula: quantity × unit price × (1 − discount percentage / 100).

## Power BI report pages
1. **Overview:** revenue, orders, units sold, average order value.
2. **Product performance:** category and product revenue ranking.
3. **Customer and region:** regional contribution and top customer segments.

All data is synthetic and must not be represented as actual retailer performance.
