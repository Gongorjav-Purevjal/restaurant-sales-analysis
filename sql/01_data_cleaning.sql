-- Restaurant Sales Performance Analysis | 2025
USE RestaurantSalesDB;
GO

-- Profile missing values and invalid quantities before cleaning.
SELECT COUNT(*) AS total_rows,
       SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS missing_sale_date,
       SUM(CASE WHEN location_id IS NULL THEN 1 ELSE 0 END) AS missing_location_id,
       SUM(CASE WHEN item_id IS NULL THEN 1 ELSE 0 END) AS missing_item_id,
       SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
       SUM(CASE WHEN quantity = 0 THEN 1 ELSE 0 END) AS zero_quantity,
       SUM(CASE WHEN quantity < 0 THEN 1 ELSE 0 END) AS negative_quantity,
       SUM(CASE WHEN payment_method IS NULL THEN 1 ELSE 0 END) AS missing_payment_method,
       SUM(CASE WHEN discount_pct IS NULL THEN 1 ELSE 0 END) AS missing_discount
FROM dbo.sales_transactions;

-- Identify duplicate transaction identifiers.
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM dbo.sales_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- Inspect invalid quantities and discounts.
SELECT * FROM dbo.sales_transactions WHERE quantity <= 0 OR quantity IS NULL;
SELECT * FROM dbo.sales_transactions WHERE discount_pct < 0 OR discount_pct > 1;

-- Identify sales records without matching menu items or locations.
SELECT t.* FROM dbo.sales_transactions AS t
LEFT JOIN dbo.menu_items AS m ON t.item_id = m.item_id
WHERE m.item_id IS NULL;

SELECT t.* FROM dbo.sales_transactions AS t
LEFT JOIN dbo.Locations AS l ON t.location_id = l.location_id
WHERE l.location_id IS NULL;

-- Preview missing-value treatment without modifying the source tables.
SELECT transaction_id, payment_method,
       COALESCE(payment_method, 'Unknown') AS cleaned_payment_method,
       discount_pct, COALESCE(discount_pct, 0) AS cleaned_discount
FROM dbo.sales_transactions
WHERE payment_method IS NULL OR discount_pct IS NULL;

-- Verify that revenue is calculable after discount imputation.
SELECT t.transaction_id
FROM dbo.sales_transactions AS t
JOIN dbo.menu_items AS m ON t.item_id = m.item_id
WHERE t.quantity > 0
  AND m.unit_price * (1 - COALESCE(t.discount_pct, 0)) * t.quantity IS NULL;
