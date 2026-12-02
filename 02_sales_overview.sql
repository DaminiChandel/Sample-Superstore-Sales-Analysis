
--OVERALL_BUSINESS_PERFORMANCE

   ==========================================================
   1. CORE BUSINESS KPI SUMMARY
   ============================================================ 

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) * 100 / SUM(Sales), 2) || '%' AS Profit_Margin,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS Avg_Order_Value
FROM Orders;

/*
KEY FINDING:
Generated $2.30 million in total sales and
$286,397.02 in profit, with a 12.47% profit margin across 5,009 orders ($458.61 AOV).
*/


/* ============================================================
   2. MONTHLY SALES AND PROFIT TREND
   ============================================================ */

SELECT
    TRUNC(TO_DATE(Order_Date, 'DD/MM/RR'), 'MM') AS Order_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM Orders
GROUP BY
    TRUNC(TO_DATE(Order_Date, 'DD/MM/RR'), 'MM')
ORDER BY
    Order_Month;

/*
KEY FINDING:
Sales always peak in November and December every year,
with the highest sales in November 2019 ($118,447.83).
*/


/* ============================================================
   3. REGIONAL SALES AND PROFIT PERFORMANCE
   ============================================================ */

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Region
ORDER BY Total_Sales DESC;

/*
KEY FINDING:
The West region generated the highest sales of ($725,457.82)
and profit of ($108,418.45) while the Central region generated
the lowest profit of ($39,706.36).
*/


/* ============================================================
   4. CUSTOMER SEGMENT SALES AND PROFIT TREND
   ============================================================ */

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

/*
KEY FINDING:
The Consumer segment generated the highest sales of
($1,161,401.35) and profit of ($134,119.21) followed by the
Corporate and Home Office segments.
*/