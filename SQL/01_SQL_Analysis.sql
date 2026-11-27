/*====================================================
  Project: Retail Sales & Profitability Intelligence
  Phase 3: SQL Analysis
  Database: RetailSalesDB
  Table: dbo.Orders
====================================================*/

USE RetailSalesDB;
GO

/*
=========================================================
PROJECT: Retail Sales & Profitability Intelligence
FILE: 01_SQL_Analysis.sql
DATABASE: RetailSalesDB
TABLE: dbo.Orders

PURPOSE:
Analyze sales, profitability, customers, products,
discounts, shipping, and business performance.

DATASET:
9,994 Records
5,009 Orders
793 Customers
1,862 Unique Products
Period: 2014 - 2017
=========================================================
*/




/*=========================================================
  01. Overall Business Performance
=========================================================*/

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    COUNT(DISTINCT Customer_ID) AS TotalCustomers,
    COUNT(DISTINCT Product_ID) AS UniqueProducts,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    AVG(CAST(Discount AS DECIMAL(5,2))) * 100 AS AvgDiscountPercent,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders;
GO

/*
ANALYSIS RESULT - OVERALL BUSINESS PERFORMANCE

Total Records: 9,994
Total Orders: 5,009
Total Customers: 793
Unique Products: 1,862

Total Sales: $2,297,200.86
Total Profit: $286,397.02
Total Quantity: 37,873

Average Discount: 15.62%
Profit Margin: 12.47%

BUSINESS INSIGHTS:
- The business generated approximately $2.3M in sales.
- Overall profit reached approximately $286.4K.
- The overall profit margin was 12.47%.
*/


/*=========================================================
  02. Sales & Profit by Category
=========================================================*/

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY Category
ORDER BY TotalSales DESC;
GO

/*
ANALYSIS RESULT - CATEGORY PERFORMANCE

Technology:
Sales: $836,154.03
Profit: $145,454.95
Quantity: 6,939
Profit Margin: 17.40%

Office Supplies:
Sales: $719,047.03
Profit: $122,490.80
Quantity: 22,906
Profit Margin: 17.04%

Furniture:
Sales: $741,999.79
Profit: $18,451.27
Quantity: 8,028
Profit Margin: 2.49%

BUSINESS INSIGHTS:
- Technology generated the highest sales and profit.
- Office Supplies had the highest quantity sold.
- Furniture had the lowest profit margin.
- High sales volume does not always indicate high profitability.
*/



/*=========================================================
  03. Sales & Profit by Sub-Category
=========================================================*/

SELECT
    Category,
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY Category, Sub_Category
ORDER BY TotalProfit ASC;
GO

/*
ANALYSIS RESULT - SUB-CATEGORY PERFORMANCE

Loss-Making Sub-Categories:

Tables:
Sales: $206,965.53
Profit: -$17,725.48
Margin: -8.56%

Bookcases:
Profit: -$3,472.56
Margin: -3.02%

Supplies:
Profit: -$1,189.10
Margin: -2.55%

Highest Profit Sub-Categories:

Copiers: $55,617.82
Phones: $44,515.73
Accessories: $41,936.64

BUSINESS INSIGHTS:
- Tables is the largest loss-making sub-category.
- Copiers generated the highest sub-category profit.
- Product performance should be evaluated using both sales and profit.
*/


/*=========================================================
  04. Monthly Sales & Profit Trend
=========================================================*/

SELECT
    YEAR(Order_Date) AS OrderYear,
    MONTH(Order_Date) AS OrderMonth,
    DATENAME(MONTH, Order_Date) AS MonthName,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY
    OrderYear,
    OrderMonth;
GO

/*
ANALYSIS RESULT - MONTHLY PERFORMANCE

Period: January 2014 - December 2017
Total Months: 48

Highest Monthly Sales:
November 2017 - $118,447.82

Highest Monthly Profit:
December 2016 - $17,885.31

Highest Monthly Profit Margin:
March 2015 - 25.13%

Lowest Monthly Profit Margin:
January 2015 - -18.05%

Loss-Making Months:
July 2014
January 2015

BUSINESS INSIGHTS:
- The month with the highest sales did not generate the highest profit.
- Monthly profitability fluctuated during the analyzed period.
- Sales and profit margin should be evaluated together.
*/


/*=========================================================
  05. Sales & Profit by Region
=========================================================*/

SELECT
    Region,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY Region
ORDER BY TotalProfit DESC;
GO

/*
ANALYSIS RESULT - REGIONAL PERFORMANCE

West:
Sales: $725,457.82
Profit: $108,418.45
Margin: 14.94%

East:
Sales: $678,781.24
Profit: $91,522.78
Margin: 13.48%

South:
Sales: $391,721.91
Profit: $46,749.43
Margin: 11.93%

Central:
Sales: $501,239.89
Profit: $39,706.36
Margin: 7.92%

BUSINESS INSIGHTS:
- West is the strongest region in sales and profitability.
- Central has higher sales than South but lower total profit.
- Central recorded the lowest profit margin.
*/


/*=========================================================
  06. Sales & Profit by Customer Segment
=========================================================*/

SELECT
    Segment,
    COUNT(DISTINCT Customer_ID) AS TotalCustomers,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY Segment
ORDER BY TotalProfit DESC;
GO

/*
ANALYSIS RESULT - CUSTOMER SEGMENTS

Consumer:
Customers: 409
Orders: 2,586
Sales: $1,161,401.34
Profit: $134,119.21
Margin: 11.55%

Corporate:
Customers: 236
Orders: 1,514
Sales: $706,146.36
Profit: $91,979.13
Margin: 13.03%

Home Office:
Customers: 148
Orders: 909
Sales: $429,653.15
Profit: $60,298.68
Margin: 14.03%

BUSINESS INSIGHTS:
- Consumer generated the highest sales and total profit.
- Home Office recorded the highest profit margin.
- Segment performance differs depending on the metric used.
*/

/*====================================================
  07. Top 10 Most Profitable Customers
====================================================*/
SELECT TOP 10
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit) / NULLIF(SUM(Sales), 0) * 100 AS ProfitMargin
FROM dbo.Orders
GROUP BY Customer_Name
ORDER BY TotalProfit DESC;

/*====================================================
  08. Top 10 Loss-Making Customers
====================================================*/
SELECT TOP 10
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit) / NULLIF(SUM(Sales), 0) * 100 AS ProfitMargin
FROM dbo.Orders
GROUP BY Customer_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;


/*====================================================
  09. Discount Impact on Profitability
====================================================*/
WITH DiscountGroups AS
(
    SELECT
        CASE
            WHEN CAST(Discount AS DECIMAL(5,2)) = 0
                THEN 'No Discount'
            WHEN CAST(Discount AS DECIMAL(5,2)) <= 0.20
                THEN 'Low'
            WHEN CAST(Discount AS DECIMAL(5,2)) <= 0.40
                THEN 'Medium'
            WHEN CAST(Discount AS DECIMAL(5,2)) <= 0.60
                THEN 'High'
            ELSE 'Very High'
        END AS DiscountLevel,
        Sales,
        Profit
    FROM dbo.Orders
)
SELECT
    DiscountLevel,
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    AVG(Profit) AS AvgProfit,
    SUM(Profit) / NULLIF(SUM(Sales), 0) * 100 AS ProfitMargin
FROM DiscountGroups
GROUP BY DiscountLevel
ORDER BY
    CASE DiscountLevel
        WHEN 'No Discount' THEN 1
        WHEN 'Low' THEN 2
        WHEN 'Medium' THEN 3
        WHEN 'High' THEN 4
        WHEN 'Very High' THEN 5
    END;



/*====================================================
  10. Shipping Mode Performance
====================================================*/

SELECT
    Ship_Mode,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    AVG(DATEDIFF(DAY, Order_Date, Ship_Date)) AS AvgShippingDays,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY Ship_Mode
ORDER BY TotalOrders DESC;
GO



/*====================================================
  11. Profitability by Shipping Mode and Category
====================================================*/

SELECT
    Ship_Mode,
    Category,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    Ship_Mode,
    Category
ORDER BY
    Ship_Mode,
    Category;
GO


/*====================================================
  12. Top 10 Most Profitable Products
====================================================*/

SELECT TOP 10
    Product_ID,
    Product_Name,
    Category,
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    Product_ID,
    Product_Name,
    Category,
    Sub_Category
ORDER BY
    TotalProfit DESC;
GO


/*====================================================
  13. Top 10 Loss-Making Products
====================================================*/

SELECT TOP 10
    Product_ID,
    Product_Name,
    Category,
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    Product_ID,
    Product_Name,
    Category,
    Sub_Category
HAVING SUM(Profit) < 0
ORDER BY
    TotalProfit ASC;
GO



/*====================================================
  14. Discount Analysis for Loss-Making Products
====================================================*/

SELECT TOP 10
    Product_ID,
    Product_Name,
    Category,
    Sub_Category,
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    AVG(CAST(Discount AS DECIMAL(5,2))) AS AvgDiscount,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    Product_ID,
    Product_Name,
    Category,
    Sub_Category
HAVING SUM(Profit) < 0
ORDER BY
    TotalProfit ASC;
GO


/*====================================================
  15. Transaction-Level Loss Investigation
====================================================*/

SELECT
    Order_ID,
    Order_Date,
    Product_ID,
    Product_Name,
    Customer_Name,
    Sales,
    Quantity,
    CAST(Discount AS DECIMAL(5,2)) AS Discount,
    Profit
FROM dbo.Orders
WHERE Product_ID IN
(
    'TEC-MA-10000418',
    'TEC-MA-10000822',
    'TEC-MA-10004125',
    'FUR-TA-10000198',
    'FUR-TA-10001889',
    'OFF-BI-10004995',
    'TEC-MA-10002412',
    'OFF-SU-10002881',
    'FUR-TA-10001950',
    'FUR-TA-10004289'
)
ORDER BY
    Product_ID,
    Profit ASC;
GO


/*====================================================
  16. Discount vs Profitability by Sub-Category
====================================================*/

SELECT
    Category,
    Sub_Category,
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    AVG(CAST(Discount AS DECIMAL(5,2))) AS AvgDiscount,
    AVG(Profit) AS AvgProfitPerRecord,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY
    Category,
    Sub_Category
ORDER BY
    Category,
    ProfitMargin ASC;
GO


/*====================================================
  17. Annual Sales and Profitability Analysis
====================================================*/

SELECT
    YEAR(Order_Date) AS OrderYear,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Orders
GROUP BY YEAR(Order_Date)
ORDER BY OrderYear;
GO



/*====================================================
  18. Year-over-Year Growth Analysis
====================================================*/

WITH AnnualPerformance AS
(
    SELECT
        YEAR(Order_Date) AS OrderYear,
        SUM(Sales) AS TotalSales,
        SUM(Profit) AS TotalProfit
    FROM dbo.Orders
    GROUP BY YEAR(Order_Date)
),
AnnualGrowth AS
(
    SELECT
        OrderYear,
        TotalSales,
        TotalProfit,

        LAG(TotalSales) OVER (
            ORDER BY OrderYear
        ) AS PreviousYearSales,

        LAG(TotalProfit) OVER (
            ORDER BY OrderYear
        ) AS PreviousYearProfit

    FROM AnnualPerformance
)
SELECT
    OrderYear,
    TotalSales,
    TotalProfit,
    PreviousYearSales,
    PreviousYearProfit,

    ROUND(
        (TotalSales - PreviousYearSales) * 100.0
        / NULLIF(PreviousYearSales, 0),
        2
    ) AS SalesGrowthPercent,

    ROUND(
        (TotalProfit - PreviousYearProfit) * 100.0
        / NULLIF(ABS(PreviousYearProfit), 0),
        2
    ) AS ProfitGrowthPercent

FROM AnnualGrowth
ORDER BY OrderYear;
GO




