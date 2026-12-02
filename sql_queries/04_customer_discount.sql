
--CUSTOMER AND DISCOUNT ANALYSIS

/* ============================================================
   1. TOP LOYAL CUSTOMER ANALYSIS
   ============================================================ */

SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    COUNT(DISTINCT ORDER_ID) AS TOTAL_ORDERS,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES
FROM ORDERS
GROUP BY
    CUSTOMER_ID,
    CUSTOMER_NAME
HAVING COUNT(DISTINCT ORDER_ID) > 1
ORDER BY TOTAL_ORDERS DESC;

/*
KEY FINDING:
Emily Phan was identified as the most loyal customer,
placing 17 orders.
*/


/* ============================================================
   2. CUSTOMER ORDER RETURN ANALYSIS
   ============================================================ */

SELECT
    O.CUSTOMER_ID,
    O.CUSTOMER_NAME,
    COUNT(DISTINCT R.ORDER_ID) AS TOTAL_RETURNS
FROM ORDERS O
JOIN RETURN R
    ON O.ORDER_ID = R.ORDER_ID
GROUP BY
    O.CUSTOMER_ID,
    O.CUSTOMER_NAME
ORDER BY TOTAL_RETURNS DESC;

/*
KEY FINDING:
6 customers recorded the highest number of returned orders,
with 3 returns each, highlighting repeat return behaviour.
*/


/* ============================================================
   3. TOP 10 CUSTOMERS BY PROFIT
   ============================================================ */

SELECT
    CUSTOMER_NAME,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY CUSTOMER_NAME
ORDER BY TOTAL_PROFIT DESC
FETCH FIRST 10 ROWS ONLY;

/*
KEY FINDING:
Tamara Chand ranked first, generating
the highest profit of $8,981.
*/


/* ============================================================
   4. HIGH-DISCOUNT, NEGATIVE-PROFIT PRODUCTS
   ============================================================ */

SELECT
    PRODUCT_NAME,
    ROUND(AVG(DISCOUNT) * 100, 2) AS AVG_DISCOUNT_PERCENT,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY PRODUCT_NAME
HAVING AVG(DISCOUNT) >= 0.20
   AND SUM(PROFIT) < 0
ORDER BY TOTAL_PROFIT;

/*
KEY FINDING:
 Cubify CubeX 3D Printer Double Head Print had the
highest loss of $8,879 at an average discount of 53.33%.
*/


/* ============================================================
   5. PROFITABLE DISCOUNTED PRODUCTS
   ============================================================ */

SELECT
    PRODUCT_NAME,
    ROUND(AVG(DISCOUNT) * 100, 2) AS AVG_DISCOUNT_PERCENT,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY PRODUCT_NAME
HAVING AVG(DISCOUNT) >= 0.20
   AND SUM(PROFIT) > 0
ORDER BY TOTAL_PROFIT DESC;

/*
KEY FINDING:
Fellowes PB500 Electric Punch Plastic Comb Binding Machine
with Manual Bind generated the highest positive profit of
$7,753 despite being sold at an average discount of 24%.
*/


/* ============================================================
   6. PROFIT BY DISCOUNT LEVEL
   ============================================================ */

SELECT
    DISCOUNT,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT,
    ROUND(
        SUM(PROFIT) * 100 / SUM(SALES),
        2
    ) AS PROFIT_MARGIN_PERCENTAGE
FROM ORDERS
GROUP BY DISCOUNT
ORDER BY TOTAL_PROFIT DESC;

/*
KEY FINDING:
The 0% discount level generated the highest total profit
of $320,987. In contrast, discount levels above 20%
and higher were associated with negative profit.
*/






