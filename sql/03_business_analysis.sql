-- Restaurant Sales Performance Analysis | 2025
USE RestaurantSalesDB;
GO

-- Prerequisite: run 06_create_view.sql first.
-- Compare revenue, transaction volume and profitability by location.
SELECT location_name, SUM(revenue) AS total_revenue,
       COUNT(DISTINCT transaction_id) AS total_transactions,
       SUM(gross_profit) AS gross_profit,
       CAST(100.0 * SUM(gross_profit) / NULLIF(SUM(revenue), 0) AS DECIMAL(10,2)) AS gross_profit_margin,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_revenue_per_transaction
FROM dbo.vw_restaurant_sales
GROUP BY location_name ORDER BY total_revenue DESC;

-- Track monthly revenue and transaction volume across all locations.
SELECT YEAR(sale_date) AS sale_year, MONTH(sale_date) AS sale_month,
       SUM(revenue) AS total_revenue, COUNT(DISTINCT transaction_id) AS total_transactions,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_transaction_value
FROM dbo.vw_restaurant_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;

-- Compare monthly performance by location.
SELECT location_name, YEAR(sale_date) AS sale_year, MONTH(sale_date) AS sale_month,
       SUM(revenue) AS total_revenue, COUNT(DISTINCT transaction_id) AS total_transactions
FROM dbo.vw_restaurant_sales
GROUP BY location_name, YEAR(sale_date), MONTH(sale_date)
ORDER BY location_name, sale_year, sale_month;

-- Rank menu items by revenue and report quantities sold.
SELECT item_name, SUM(quantity) AS total_quantity,
       COUNT(DISTINCT transaction_id) AS total_transactions, SUM(revenue) AS total_revenue
FROM dbo.vw_restaurant_sales
GROUP BY item_name ORDER BY total_revenue DESC;

-- Compare category revenue and its share of total revenue.
SELECT category, SUM(quantity) AS total_quantity, SUM(revenue) AS total_revenue,
       CAST(100.0 * SUM(revenue) / NULLIF(SUM(SUM(revenue)) OVER (), 0) AS DECIMAL(10,2)) AS revenue_share_pct
FROM dbo.vw_restaurant_sales
GROUP BY category ORDER BY total_revenue DESC;

-- Examine category performance in Fairfax.
SELECT location_name, category, SUM(quantity) AS total_quantity,
       COUNT(DISTINCT transaction_id) AS total_transactions, SUM(revenue) AS total_revenue
FROM dbo.vw_restaurant_sales WHERE location_name = 'Fairfax'
GROUP BY location_name, category ORDER BY total_revenue DESC;

-- Compare weekday and weekend sales (English weekday names).
SET LANGUAGE us_english;
;WITH DayTypes AS (
    SELECT transaction_id, revenue,
           CASE WHEN DATENAME(weekday, sale_date) IN ('Saturday', 'Sunday')
                THEN 'Weekend' ELSE 'Weekday' END AS day_type
    FROM dbo.vw_restaurant_sales
)
SELECT day_type, COUNT(DISTINCT transaction_id) AS total_transactions,
       SUM(revenue) AS total_revenue,
       CAST(SUM(revenue) / NULLIF(COUNT(DISTINCT transaction_id), 0) AS DECIMAL(10,2)) AS average_transaction_value
FROM DayTypes GROUP BY day_type;

-- Rank hourly revenue to identify peak and slow sales periods.
SELECT DATEPART(hour, sale_time) AS sale_hour, SUM(revenue) AS total_revenue,
       COUNT(DISTINCT transaction_id) AS total_transactions
FROM dbo.vw_restaurant_sales GROUP BY DATEPART(hour, sale_time) ORDER BY total_revenue DESC;

-- Compare total menu item costs and average cost per unit sold.
SELECT item_name, SUM(cost) AS total_cost, SUM(quantity) AS total_quantity,
       CAST(SUM(cost) / NULLIF(SUM(quantity), 0) AS DECIMAL(10,2)) AS cost_per_item
FROM dbo.vw_restaurant_sales GROUP BY item_name ORDER BY total_cost DESC;
