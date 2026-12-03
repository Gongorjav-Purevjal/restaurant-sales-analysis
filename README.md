# Restaurant Sales Performance Analysis | 2025

## Project Overview

This project analyzes restaurant sales performance across five locations in Northern Virginia throughout 2025. The objective is to identify revenue trends, evaluate profitability, understand menu performance, and provide data-driven business recommendations.

Drawing on my restaurant management experience, I developed an interactive Tableau dashboard to help management monitor key performance indicators and identify opportunities for business improvement.

## Tools and Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Excel
- Tableau Public

## Business Objectives

- Compare revenue and profitability across restaurant locations.
- Identify monthly revenue trends.
- Analyze peak and slow sales hours.
- Identify the highest-revenue menu items and categories.
- Develop business recommendations based on analytical findings.

## Dataset Overview

- Original transaction records: 10,000
- Valid transaction records: 9,980
- Analysis period: January 1 – December 31, 2025
- Restaurant locations: Fairfax, Arlington, Reston, Vienna, and Falls Church

The dataset includes transaction dates, transaction times, menu items, categories, quantities, unit prices, unit costs, discounts, payment methods, and restaurant locations.

## Data Cleaning and Validation

SQL Server was used to perform data quality checks and prepare the dataset for analysis.

- Identified and excluded 20 records with zero quantities.
- Replaced 44 missing payment methods with "Unknown".
- Treated 24 missing discount values as zero.
- Checked for duplicate transaction IDs.
- Checked for negative quantities and invalid discount values.
- Validated relationships between sales and location tables.
- Cross-validated Tableau KPI calculations against SQL query results.

## SQL Skills Demonstrated

- JOINs
- Aggregate functions
- GROUP BY and ORDER BY
- WHERE and HAVING
- CASE WHEN statements
- COALESCE and NULLIF
- Common Table Expressions (CTEs)
- Date and time functions
- Data type conversion
- Conditional aggregation
- Business KPI calculations

## Key Performance Indicators

| KPI | Result |
| --- | ---: |
| Total Revenue | $183,207.20 |
| Total Transactions | 9,980 |
| Gross Profit | $124,156.26 |
| Gross Profit Margin | 67.77% |
| Average Transaction Value | $18.36 |

## Key Findings

### 1. Location Performance

| Location | Revenue |
| --- | ---: |
| Fairfax | $48,546.70 |
| Arlington | $44,052.06 |
| Reston | $38,578.37 |
| Vienna | $30,762.69 |
| Falls Church | $21,267.38 |

Fairfax generated the highest revenue, while Falls Church generated the lowest, with a revenue gap of approximately 56.19%.

Average transaction values were relatively consistent across locations, suggesting that transaction volume may be the primary driver of revenue differences.

### 2. Profitability Analysis

Fairfax generated the highest gross profit of $32,927.79, while Falls Church generated the lowest at $14,391.63.

Gross profit margins remained relatively consistent across all five locations, suggesting that revenue differences were the primary driver of gross profit disparities.

### 3. Monthly Revenue Trends

- Highest revenue month: December ($16,350.10)
- Lowest revenue month: October ($14,264.23)
- Revenue gap: 12.76%

Monthly revenue remained relatively stable throughout the year. December's higher revenue may be associated with holiday demand, although additional historical data is needed to confirm seasonal patterns.

### 4. Hourly Revenue Analysis

| Peak Hour | Revenue |
| --- | ---: |
| 7 PM | $23,579.71 |
| 6 PM | $23,069.64 |
| 1 PM | $21,640.46 |

The three highest-revenue hours generated a combined $68,289.81, accounting for approximately 37.27% of total revenue.

The lowest-revenue hours were 10 AM, 11 AM, and 4 PM.

Revenue patterns indicate clear lunch and dinner rush periods.

### 5. Menu Performance

| Menu Item | Revenue |
| --- | ---: |
| Beef Pho | $39,778.57 |
| Chicken Pho | $28,812.41 |
| Fried Rice | $24,038.32 |
| Vermicelli Bowl | $22,303.40 |
| Banh Mi | $21,795.48 |

The five highest-revenue menu items accounted for approximately 74.63% of total revenue.

| Category | Revenue | Revenue Share |
| --- | ---: | ---: |
| Entree | $153,361.62 | 83.71% |
| Appetizer | $16,701.83 | 9.12% |
| Beverage | $10,232.84 | 5.59% |
| Dessert | $2,910.91 | 1.59% |

Entrees dominated revenue, indicating potential opportunities to increase sales across complementary menu categories.

## Business Recommendations

### Location Performance

- Investigate customer traffic and transaction volume at Falls Church.
- Evaluate successful sales strategies from Fairfax for potential implementation at lower-revenue locations.

### Profitability

- Increase transaction volume and average transaction value.
- Evaluate supplier costs, inventory management, and food waste.
- Conduct item-level profitability analysis to identify high-margin products.

### Monthly Revenue

- Test targeted promotions during low-revenue periods.
- Adjust staffing and inventory based on anticipated demand.
- Analyze additional years of sales data to improve seasonal forecasting.

### Operational Efficiency

- Align staffing levels with peak customer demand.
- Introduce happy hour promotions during slower periods.
- Evaluate potential operating-hour adjustments based on revenue, labor costs, and customer demand.

### Menu Performance

- Introduce lunch and dinner combo meals.
- Promote appetizers, beverages, and desserts through upselling.
- Evaluate menu item profitability before making pricing and promotional decisions.

## Interactive Tableau Dashboard

The dashboard includes five KPI cards and six visualizations:

- Revenue by Location
- Gross Profit by Location
- Monthly Revenue Trend
- Revenue by Hour
- Top 5 Menu Items by Revenue
- Revenue by Category

Interactive location and month filters allow users to explore restaurant performance across different locations and time periods.

**Interactive Dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/gongorjav.purevjal/viz/Restaurant_Sales_Performance_2025/RestaurantSalesPerformanceDashboard)

![Restaurant Sales Performance Dashboard](Restaurant%20Sales%20Performance%20Dashboard.png)

## Project Limitations

- The analysis covers only one year of sales data.
- The dataset's real-world provenance has not been verified.
- Gross profit calculations exclude labor, rent, utilities, and other operating expenses.
- Customer demographics and foot traffic data are unavailable.
- Missing discount values were assumed to represent no discount.
- Additional data is required to establish the underlying causes of performance differences.

## Future Analysis Opportunities

- Menu item profitability analysis
- Labor cost and staffing optimization
- Discount effectiveness analysis
- Customer purchasing behavior
- Revenue forecasting
- Multi-year seasonal trend analysis

## Conclusion

This project demonstrates an end-to-end data analysis workflow, including data cleaning, SQL analysis, KPI validation, interactive dashboard development, business interpretation, and actionable recommendations.

The findings provide a foundation for evaluating restaurant performance and supporting data-driven business decisions.
