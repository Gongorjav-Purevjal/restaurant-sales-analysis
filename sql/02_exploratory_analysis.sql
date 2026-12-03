-- Restaurant Sales Performance Analysis | 2025
USE RestaurantSalesDB;
GO

-- Inspect the three source tables.
SELECT TOP (5) * FROM dbo.Locations;
SELECT TOP (5) * FROM dbo.menu_items;
SELECT TOP (5) * FROM dbo.sales_transactions;

-- Establish the original record count and date coverage.
SELECT COUNT(*) AS total_records, MIN(sale_date) AS first_sale_date,
       MAX(sale_date) AS last_sale_date
FROM dbo.sales_transactions;

-- Count days with recorded sales by location (not confirmed operating days).
SELECT l.location_name, COUNT(DISTINCT CAST(t.sale_date AS date)) AS recorded_sales_days
FROM dbo.sales_transactions AS t
JOIN dbo.Locations AS l ON t.location_id = l.location_id
GROUP BY l.location_name
ORDER BY recorded_sales_days DESC;

-- Identify dates without recorded sales in Falls Church.
;WITH Calendar AS (
    SELECT CAST('20250101' AS date) AS sale_date
    UNION ALL
    SELECT DATEADD(day, 1, sale_date) FROM Calendar WHERE sale_date < '20251231'
)
SELECT c.sale_date AS missing_sales_date, DATENAME(weekday, c.sale_date) AS weekday_name
FROM Calendar AS c
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.sales_transactions AS t
    JOIN dbo.Locations AS l ON t.location_id = l.location_id
    WHERE l.location_name = 'Falls Church'
      AND t.sale_date >= c.sale_date AND t.sale_date < DATEADD(day, 1, c.sale_date)
)
ORDER BY c.sale_date
OPTION (MAXRECURSION 366);

-- Examine the distribution of original payment methods.
SELECT payment_method, COUNT(*) AS total_records
FROM dbo.sales_transactions
GROUP BY payment_method;
