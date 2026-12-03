-- Restaurant Sales Performance Analysis | 2025
USE RestaurantSalesDB;
GO

-- Create a reusable cleaned sales view. Run before scripts 03 and 05.
CREATE OR ALTER VIEW dbo.vw_restaurant_sales AS
SELECT t.transaction_id, t.sale_date, t.sale_time, l.location_name,
       m.item_name, m.category, t.quantity,
       CAST(m.unit_cost AS DECIMAL(10,2)) AS unit_cost,
       CAST(m.unit_price AS DECIMAL(10,2)) AS unit_price,
       CAST(COALESCE(t.discount_pct, 0) AS DECIMAL(10,2)) AS discount_pct,
       COALESCE(t.payment_method, 'Unknown') AS payment_method,
       CAST(m.unit_price * (1 - COALESCE(t.discount_pct, 0)) * t.quantity AS DECIMAL(10,2)) AS revenue,
       CAST(t.quantity * m.unit_cost AS DECIMAL(10,2)) AS cost,
       CAST(m.unit_price * (1 - COALESCE(t.discount_pct, 0)) * t.quantity
            - t.quantity * m.unit_cost AS DECIMAL(10,2)) AS gross_profit
FROM dbo.menu_items AS m
JOIN dbo.sales_transactions AS t ON m.item_id = t.item_id
JOIN dbo.Locations AS l ON t.location_id = l.location_id
WHERE t.quantity > 0;
GO

-- Inspect the resulting view.
SELECT TOP (10) * FROM dbo.vw_restaurant_sales;
