-- Restaurant Sales Performance Analysis | 2025
USE RestaurantSalesDB;
GO

-- Prerequisite: run 06_create_view.sql first.
-- Independently reconstruct the Tableau export from the source tables.
;WITH Sales AS (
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
WHERE t.quantity > 0
)
SELECT SUM(revenue) AS total_revenue,
       COUNT(DISTINCT transaction_id) AS total_transactions,
       SUM(gross_profit) AS gross_profit,
       CAST(100.0 * SUM(gross_profit) / NULLIF(SUM(revenue), 0) AS DECIMAL(10,2)) AS gross_profit_margin,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_revenue_per_transaction
FROM Sales;
-- Expected: 183207.20 | 9980 | 124156.26 | 67.77 | 18.36

-- Validate all five KPIs for Fairfax across the full dataset.
SELECT SUM(revenue) AS total_revenue,
       COUNT(DISTINCT transaction_id) AS total_transactions,
       SUM(gross_profit) AS gross_profit,
       CAST(100.0 * SUM(gross_profit) / NULLIF(SUM(revenue), 0) AS DECIMAL(10,2)) AS gross_profit_margin,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_revenue_per_transaction
FROM dbo.vw_restaurant_sales WHERE location_name = 'Fairfax';

-- Validate the combined Fairfax and January 2025 dashboard filters.
SELECT SUM(revenue) AS total_revenue,
       COUNT(DISTINCT transaction_id) AS total_transactions,
       SUM(gross_profit) AS gross_profit,
       CAST(100.0 * SUM(gross_profit) / NULLIF(SUM(revenue), 0) AS DECIMAL(10,2)) AS gross_profit_margin,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_revenue_per_transaction
FROM dbo.vw_restaurant_sales
WHERE location_name = 'Fairfax' AND sale_date >= '20250101' AND sale_date < '20250201';
-- Expected: 3913.15 | 228 | 2659.14 | 67.95 | 17.16

-- Additional validation: compare the filtered Top 5 with Tableau.
-- This comparison still needs to be performed in Tableau.
SELECT TOP (5) item_name, SUM(revenue) AS total_revenue
FROM dbo.vw_restaurant_sales
WHERE location_name = 'Fairfax' AND sale_date >= '20250101' AND sale_date < '20250201'
GROUP BY item_name ORDER BY total_revenue DESC, item_name;
