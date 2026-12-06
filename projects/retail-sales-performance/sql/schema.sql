CREATE TABLE IF NOT EXISTS retail_orders (
    order_id TEXT PRIMARY KEY,
    order_date DATE NOT NULL,
    region TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    product_category TEXT NOT NULL,
    product TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    discount_pct NUMERIC(5, 2) NOT NULL CHECK (discount_pct BETWEEN 0 AND 100)
);
