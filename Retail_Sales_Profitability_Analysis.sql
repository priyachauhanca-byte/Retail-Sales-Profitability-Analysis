USE ivy;

/* =====================================================
   PROJECT 2: RETAIL SALES & PROFITABILITY ANALYSIS
   Database: ivy
   Table: orderdata
   Tool: MySQL 8.0
   ===================================================== */


/* 1. OVERALL BUSINESS PERFORMANCE
   Total orders, customers, sales, quantity and profit
*/

SELECT
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100, 2
    ) AS profit_margin_pct
FROM orderdata;


/* 2. STATE-WISE SALES ANALYSIS */

SELECT
    State,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY State
ORDER BY total_sales DESC;


/* 3. TOP 5 STATES BY SALES */

SELECT
    State,
    ROUND(SUM(Sales), 2) AS total_sales
FROM orderdata
GROUP BY State
ORDER BY total_sales DESC
LIMIT 5;


/* 4. LOSS-MAKING STATES */

SELECT
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


/* 5. CATEGORY-WISE PERFORMANCE */

SELECT
    Category,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100, 2
    ) AS profit_margin_pct
FROM orderdata
GROUP BY Category
ORDER BY total_sales DESC;


/* 6. SUB-CATEGORY-WISE PROFITABILITY */

SELECT  Category,
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY Category, `Sub-Category`
ORDER BY total_profit DESC;


/* 7. LOSS-MAKING SUB-CATEGORIES */

SELECT
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


/* 8. CUSTOMER-WISE SALES ANALYSIS */

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;


/* 9. MONTHLY SALES AND PROFIT TREND */

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS order_year,
    MONTH(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS order_month,
    ROUND(SUM(Sales), 2) AS monthly_sales,
    ROUND(SUM(Profit), 2) AS monthly_profit
FROM orderdata
WHERE STR_TO_DATE(`Order Date`, '%d-%m-%Y') IS NOT NULL
GROUP BY order_year, order_month
ORDER BY order_year, order_month;


/* 10. YEAR-WISE BUSINESS PERFORMANCE */

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS order_year,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS annual_sales,
    ROUND(SUM(Profit), 2) AS annual_profit
FROM orderdata
WHERE STR_TO_DATE(`Order Date`, '%d-%m-%Y') IS NOT NULL
GROUP BY order_year
ORDER BY order_year;


/* 11. HIGH-VALUE ORDERS
   Orders with sales greater than average row-level sales
*/

SELECT
    `Order ID`,
    `Customer Name`,
    `Product Name`,
    Sales,
    Profit
FROM orderdata
WHERE Sales > (
    SELECT AVG(Sales)
    FROM orderdata
)
ORDER BY Sales DESC
LIMIT 20;


/* 12. DISCOUNT-WISE PROFIT ANALYSIS */

SELECT
    Discount,
    COUNT(*) AS total_records,
    ROUND(AVG(Sales), 2) AS avg_sales,
    ROUND(AVG(Profit), 2) AS avg_profit,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY Discount
ORDER BY Discount;


/* 13. PROFITABLE VS LOSS-MAKING ORDERS */

SELECT
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END AS order_category,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orderdata
GROUP BY order_category;


/* 14. SHIPPING TIME ANALYSIS */

SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(
        AVG(
            DATEDIFF(
                STR_TO_DATE(`Ship Date`, '%d-%m-%Y'),
                STR_TO_DATE(`Order Date`, '%d-%m-%Y')
            )
        ), 2
    ) AS avg_shipping_days
FROM orderdata
WHERE STR_TO_DATE(`Order Date`, '%d-%m-%Y') IS NOT NULL
  AND STR_TO_DATE(`Ship Date`, '%d-%m-%Y') IS NOT NULL
GROUP BY `Ship Mode`
ORDER BY avg_shipping_days;


/* 15. DATA QUALITY CHECKS */

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN `Order ID` IS NULL
        OR TRIM(`Order ID`) = '' THEN 1 ELSE 0 END)
        AS missing_order_ids,

    SUM(CASE WHEN `Customer Name` IS NULL
        OR TRIM(`Customer Name`) = '' THEN 1 ELSE 0 END)
        AS missing_customer_names,

    SUM(CASE WHEN Sales IS NULL OR Sales < 0
        THEN 1 ELSE 0 END) AS invalid_sales,

    SUM(CASE WHEN Profit IS NULL
        THEN 1 ELSE 0 END) AS missing_profit,

    SUM(CASE WHEN Quantity IS NULL OR Quantity <= 0
        THEN 1 ELSE 0 END) AS invalid_quantity,

    SUM(CASE WHEN Discount < 0 OR Discount > 1
        THEN 1 ELSE 0 END) AS invalid_discount,

    SUM(CASE WHEN STR_TO_DATE(
        `Order Date`, '%d-%m-%Y'
    ) IS NULL THEN 1 ELSE 0 END) AS invalid_order_dates

FROM orderdata;

