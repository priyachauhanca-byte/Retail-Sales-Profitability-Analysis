# Retail Sales & Profitability Analysis

## Project Overview

This project focuses on analysing retail sales data using **MySQL** to understand business performance, profitability, customer purchasing patterns, product performance, and shipping trends.

The objective is to extract meaningful business insights from retail transaction data and identify areas of strong performance and potential improvement.

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL

## Dataset Overview

The dataset contains **6,449 records** with information related to:

- Orders and customers
- Product categories and sub-categories
- Sales, quantity, discount, and profit
- Order dates and shipping dates
- Shipping modes
- Geographic information such as states, cities, and regions

**Database Table:** `orderdata`
**Dataset Source:** Provided by Ivy Professional School for educational and analytical purposes.

## SQL Concepts Used

- Aggregate Functions: `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`
- Filtering: `WHERE`, `HAVING`
- Grouping: `GROUP BY`
- Sorting: `ORDER BY`
- Date Functions: `STR_TO_DATE()`, `DATEDIFF()`
- Conditional Logic: `CASE WHEN`
- Subqueries
- Distinct Counts
- Profit Margin Calculations

## Business Analysis & SQL Queries

The project includes 15 SQL analysis questions:

1. **Overall Business Performance:** Analysed total orders, customers, quantity sold, sales, profit, and profit margin.
2. **State-wise Sales Analysis:** Compared sales and profitability across different states.
3. **Top 5 States by Sales:** Identified the five highest revenue-generating states.
4. **Loss-Making States:** Identified states generating negative profits.
5. **Category-wise Performance:** Compared sales, profit, and profit margins across product categories.
6. **Sub-Category Profitability:** Analysed sales and profit across product sub-categories.
7. **Loss-Making Sub-Categories:** Identified product sub-categories generating losses.
8. **Top 10 Customers by Sales:** Identified customers contributing the highest sales.
9. **Monthly Sales and Profit Trends:** Analysed monthly business performance over time.
10. **Year-wise Sales & Profit Analysis:** Compared annual sales and profitability.
11. **High-Value Sales Records:** Identified individual sales records with values above average.
12. **Discount-wise Profit Analysis:** Examined how different discount levels relate to profitability.
13. **Profitability Classification:** Classified records as profitable, loss-making, or break-even.
14. **Shipping Time Analysis:** Evaluated average shipping duration across different shipping modes.
15. **Data Quality Checks:** Checked missing values and invalid data in selected columns.

## Key Business Insights

- Total sales were **1,509,972.94**, with total profit of **180,062.71**.
- Overall profit margin was approximately **11.92%**.
- California generated the highest sales among the states analysed.
- New York generated the highest state-level profit.
- Texas recorded the largest state-level loss.
- Technology was the strongest-performing category by total profit.
- Furniture had a relatively low profit margin compared with other categories.
- Phones generated the highest profit among the analysed sub-categories.
- Tables recorded the largest sub-category loss.
- Sean Miller was the highest-sales customer among the top 10 customers, but his sales were associated with a negative total profit.
- November 2017 recorded the highest monthly sales in the analysed period.
- 2017 was the strongest year in terms of total sales and profit.
- Higher discount levels, particularly 30% and above, were associated with negative total profit in this dataset.
- Same Day shipping had the shortest average shipping duration, while Standard Class had the longest.

## Business Recommendations

Based on the SQL analysis and business insights, the following recommendations can help improve business performance:

1. **Review Loss-Making States:** Investigate pricing, discount strategies, and operational costs in states such as Texas, Illinois, and Pennsylvania to identify the reasons behind negative profitability.

2. **Improve Furniture Profitability:** Review the pricing and discount strategies for Tables and Bookcases, as both sub-categories recorded negative profits.

3. **Monitor Discount Strategies:** Evaluate the impact of higher discount levels, particularly discounts of 30% and above, on overall profitability before offering them.

4. **Focus on Profitable Categories:** Continue monitoring the performance of Technology and Office Supplies, which generated comparatively strong profits.

5. **Analyse High-Value Customers:** Review customer-level profitability alongside sales revenue to understand which customers contribute positively to business performance.

6. **Monitor Shipping Performance:** Continue tracking delivery times across shipping modes to maintain efficient shipping operations.

## Data Quality Results

The data quality checks identified:

- Total Records: 6,449
- Missing Order IDs: 0
- Missing Customer Names: 0
- Invalid Sales Values: 0
- Missing Profit Values: 0
- Invalid Quantity Values: 0
- Invalid Discount Values: 0
- Invalid Order Dates: 0

No issues were detected in the fields covered by these checks.

## Conclusion

This project demonstrates how SQL can be used to analyse retail business data and extract meaningful insights.

The analysis highlights differences in state-wise profitability, product performance, customer contribution, discount patterns, and shipping efficiency.

These insights can help businesses better understand their sales performance, identify loss-making areas, and support data-driven decision-making.

## Project Files

- `Retail_Sales_Profitability_Analysis.sql` – Contains all 15 SQL queries used in the analysis.
- `README.md` – Contains the project overview, analysis details, key findings, and conclusion.
