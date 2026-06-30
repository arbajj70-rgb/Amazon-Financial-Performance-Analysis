-- ============================================================
-- AMAZON FINANCIAL ANALYSIS - SQL SCRIPT
-- Dataset: amazon_financial (30,000 records, 2022-2024)
-- ============================================================

-- TABLE CREATION
CREATE TABLE amazon_financial (
    Order_ID         VARCHAR(20) PRIMARY KEY,
    Order_Date       DATE,
    Region           VARCHAR(30),
    Country          VARCHAR(30),
    Product_Category VARCHAR(30),
    Product_Name     VARCHAR(50),
    Units_Sold       INT,
    Unit_Price       DECIMAL(10,2),
    Revenue          DECIMAL(12,2),
    Cost             DECIMAL(12,2),
    Shipping_Cost    DECIMAL(10,2),
    Marketing_Cost   DECIMAL(10,2),
    Operating_Expense DECIMAL(10,2),
    Profit           DECIMAL(12,2),
    Customer_Type    VARCHAR(15)
);

-- ============================================================
-- PAGE 1: EXECUTIVE KPIs
-- ============================================================

-- 1. Total Revenue
SELECT ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM amazon_financial;

-- 2. Total Profit
SELECT ROUND(SUM(Profit), 2) AS Total_Profit
FROM amazon_financial;

-- 3. Profit Margin %
SELECT ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Profit_Margin_Pct
FROM amazon_financial;

-- 4. Total Orders & Average Order Value
SELECT
    COUNT(DISTINCT Order_ID)              AS Total_Orders,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Order_ID), 2) AS Avg_Order_Value
FROM amazon_financial;

-- 5. Total Expenses
SELECT
    ROUND(SUM(Shipping_Cost), 2)    AS Total_Shipping,
    ROUND(SUM(Marketing_Cost), 2)   AS Total_Marketing,
    ROUND(SUM(Operating_Expense), 2) AS Total_Operating,
    ROUND(SUM(Shipping_Cost + Marketing_Cost + Operating_Expense), 2) AS Grand_Total_Expenses
FROM amazon_financial;

-- ============================================================
-- PAGE 2: PROFITABILITY ANALYSIS
-- ============================================================

-- 6. Revenue & Profit by Category
SELECT
    Product_Category,
    ROUND(SUM(Revenue), 2)                              AS Revenue,
    ROUND(SUM(Profit), 2)                               AS Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2)         AS Margin_Pct,
    COUNT(DISTINCT Order_ID)                            AS Orders
FROM amazon_financial
GROUP BY Product_Category
ORDER BY Profit DESC;

-- 7. Top 10 Products by Profit
SELECT
    Product_Name,
    Product_Category,
    ROUND(SUM(Revenue), 2)   AS Revenue,
    ROUND(SUM(Profit), 2)    AS Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Margin_Pct
FROM amazon_financial
GROUP BY Product_Name, Product_Category
ORDER BY Profit DESC
LIMIT 10;

-- 8. Bottom 10 Products by Profit
SELECT
    Product_Name,
    Product_Category,
    ROUND(SUM(Revenue), 2)   AS Revenue,
    ROUND(SUM(Profit), 2)    AS Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Margin_Pct
FROM amazon_financial
GROUP BY Product_Name, Product_Category
ORDER BY Profit ASC
LIMIT 10;

-- 9. Waterfall – Revenue to Profit Bridge
SELECT
    'Revenue'          AS Component, ROUND(SUM(Revenue), 2)           AS Amount FROM amazon_financial
UNION ALL SELECT
    'Cost (COGS)'      AS Component, ROUND(-SUM(Cost), 2)             AS Amount FROM amazon_financial
UNION ALL SELECT
    'Shipping Cost'    AS Component, ROUND(-SUM(Shipping_Cost), 2)    AS Amount FROM amazon_financial
UNION ALL SELECT
    'Marketing Cost'   AS Component, ROUND(-SUM(Marketing_Cost), 2)   AS Amount FROM amazon_financial
UNION ALL SELECT
    'Operating Expense'AS Component, ROUND(-SUM(Operating_Expense),2) AS Amount FROM amazon_financial
UNION ALL SELECT
    'Net Profit'       AS Component, ROUND(SUM(Profit), 2)            AS Amount FROM amazon_financial;

-- ============================================================
-- PAGE 3: REGIONAL ANALYSIS
-- ============================================================

-- 10. Revenue & Profit by Region
SELECT
    Region,
    ROUND(SUM(Revenue), 2)                     AS Revenue,
    ROUND(SUM(Profit), 2)                      AS Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT Order_ID)                   AS Orders,
    ROUND(AVG(Revenue), 2)                     AS Avg_Order_Value
FROM amazon_financial
GROUP BY Region
ORDER BY Revenue DESC;

-- 11. Revenue by Country (Top 10)
SELECT
    Country,
    Region,
    ROUND(SUM(Revenue), 2)   AS Revenue,
    ROUND(SUM(Profit), 2)    AS Profit,
    COUNT(DISTINCT Order_ID) AS Orders
FROM amazon_financial
GROUP BY Country, Region
ORDER BY Revenue DESC
LIMIT 10;

-- 12. Category performance by Region
SELECT
    Region,
    Product_Category,
    ROUND(SUM(Revenue), 2)                     AS Revenue,
    ROUND(SUM(Profit), 2)                      AS Profit,
    ROUND(SUM(Profit)/SUM(Revenue)*100,2)      AS Margin_Pct
FROM amazon_financial
GROUP BY Region, Product_Category
ORDER BY Region, Revenue DESC;

-- ============================================================
-- PAGE 4: EXPENSE ANALYSIS
-- ============================================================

-- 13. Expense Breakdown by Category
SELECT
    Product_Category,
    ROUND(SUM(Shipping_Cost), 2)     AS Shipping,
    ROUND(SUM(Marketing_Cost), 2)    AS Marketing,
    ROUND(SUM(Operating_Expense), 2) AS Operating,
    ROUND(SUM(Shipping_Cost + Marketing_Cost + Operating_Expense), 2) AS Total_Expenses,
    ROUND(SUM(Shipping_Cost + Marketing_Cost + Operating_Expense) / SUM(Revenue) * 100, 2) AS Exp_To_Rev_Pct
FROM amazon_financial
GROUP BY Product_Category
ORDER BY Total_Expenses DESC;

-- 14. Monthly Expense Trend
SELECT
    YEAR(Order_Date)  AS Year,
    MONTH(Order_Date) AS Month,
    ROUND(SUM(Shipping_Cost), 2)     AS Shipping,
    ROUND(SUM(Marketing_Cost), 2)    AS Marketing,
    ROUND(SUM(Operating_Expense), 2) AS Operating,
    ROUND(SUM(Shipping_Cost + Marketing_Cost + Operating_Expense), 2) AS Total_Expenses
FROM amazon_financial
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

-- 15. Expense vs Profit Correlation by Region
SELECT
    Region,
    ROUND(SUM(Shipping_Cost + Marketing_Cost + Operating_Expense), 2) AS Total_Expenses,
    ROUND(SUM(Profit), 2)       AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Shipping_Cost + Marketing_Cost + Operating_Expense), 2) AS Profit_Per_Dollar_Spent
FROM amazon_financial
GROUP BY Region
ORDER BY Profit_Per_Dollar_Spent DESC;

-- ============================================================
-- PAGE 5: CUSTOMER ANALYSIS
-- ============================================================

-- 16. Prime vs Non-Prime Summary
SELECT
    Customer_Type,
    COUNT(DISTINCT Order_ID)                   AS Orders,
    ROUND(SUM(Revenue), 2)                     AS Revenue,
    ROUND(SUM(Profit), 2)                      AS Profit,
    ROUND(SUM(Profit)/SUM(Revenue)*100, 2)     AS Margin_Pct,
    ROUND(AVG(Revenue), 2)                     AS Avg_Order_Value,
    ROUND(SUM(Revenue) * 100.0 /
        (SELECT SUM(Revenue) FROM amazon_financial), 2) AS Rev_Share_Pct
FROM amazon_financial
GROUP BY Customer_Type;

-- 17. Prime vs Non-Prime by Category
SELECT
    Customer_Type,
    Product_Category,
    ROUND(SUM(Revenue), 2) AS Revenue,
    ROUND(SUM(Profit), 2)  AS Profit,
    COUNT(DISTINCT Order_ID) AS Orders
FROM amazon_financial
GROUP BY Customer_Type, Product_Category
ORDER BY Customer_Type, Revenue DESC;

-- 18. YoY Revenue Growth
SELECT
    YEAR(Order_Date) AS Year,
    ROUND(SUM(Revenue), 2) AS Revenue,
    ROUND(SUM(Profit), 2)  AS Profit,
    ROUND(SUM(Profit)/SUM(Revenue)*100,2) AS Margin_Pct
FROM amazon_financial
GROUP BY YEAR(Order_Date)
ORDER BY Year;

-- ============================================================
-- ADVANCED ANALYSIS
-- ============================================================

-- 19. Monthly Revenue with Running Total
SELECT
    YEAR(Order_Date)  AS Year,
    MONTH(Order_Date) AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue,
    ROUND(SUM(SUM(Revenue)) OVER (PARTITION BY YEAR(Order_Date)
        ORDER BY MONTH(Order_Date) ROWS UNBOUNDED PRECEDING), 2) AS Running_YTD
FROM amazon_financial
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

-- 20. Products with Negative Profit (Loss Leaders)
SELECT
    Product_Name,
    Product_Category,
    ROUND(SUM(Revenue), 2) AS Revenue,
    ROUND(SUM(Profit), 2)  AS Profit,
    COUNT(*)               AS Transactions
FROM amazon_financial
WHERE Profit < 0
GROUP BY Product_Name, Product_Category
ORDER BY Profit ASC;
