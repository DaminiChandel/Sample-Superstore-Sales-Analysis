
--PRODUCT AND GEOGRAPHY ANALYSIS

/* ============================================================
   1. SUBCATEGORY SALES AND PROFIT PERFORMANCE
   ============================================================ */

SELECT
    SUB_CATEGORY,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY SUB_CATEGORY
ORDER BY TOTAL_SALES DESC;

/*
KEY FINDING:
Phones generated the highest sales of ($330,007.05) while Fasteners
generated the lowest sales of ($3,024.28), Copiers contributed the
highest profit of ($55,617.82), while Tables was the least profitable
 sub-category recording a anet loss of -$17,725.48 
*/


/* ============================================================
   2. CATEGORY SALES AND PROFIT PERFORMANCE
   ============================================================ */

SELECT
    CATEGORY,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY CATEGORY
ORDER BY TOTAL_SALES DESC;

/*
KEY FINDING:
Technology generated the highest sales ($836,154.03) and profit
($145,454.95), while Furniture had the lowest profit ($18,451.27)
despite strong sales ($741,999.8).
*/


/* ============================================================
   3. TOP 10 PRODUCTS BY SALES
   ============================================================ */

SELECT
    PRODUCT_NAME,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES
FROM ORDERS
GROUP BY PRODUCT_NAME
ORDER BY TOTAL_SALES DESC
FETCH FIRST 10 ROWS ONLY;

/*
KEY FINDING:
Canon imageCLASS 2200 Advanced Copier generated the highest
sales of $61,599, followed by Fellowes PB500 Electric Punch
Plastic Comb Binding Machine with Manual Bind.
*/


/* ============================================================
   4. HIGH-SALES, NEGATIVE-PROFIT PRODUCTS
   ============================================================ */

SELECT
    PRODUCT_NAME,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY PRODUCT_NAME
HAVING SUM(PROFIT) < 0
ORDER BY TOTAL_SALES DESC
FETCH FIRST 10 ROWS ONLY;

/*
KEY FINDING:
Cisco TelePresence System EX90 Videoconferencing Unit
generated high sales of $22,638.48 but incurred a loss of
$1,811.08 indicating that high sales did not necessarily
translate into profitability.
*/


/* ============================================================
   5. STATE-WISE SALES RANKING
   ============================================================ */

SELECT
    STATE,
    ROUND(SUM(SALES), 2) AS TOTAL_SALES,
    RANK() OVER (ORDER BY SUM(SALES) DESC) AS SALES_RANK
FROM ORDERS
GROUP BY STATE
ORDER BY SALES_RANK;

/*
KEY FINDING:
California ranked first in total sales, generating $457,687.63
while North Dakota recorded the lowest total sales of $919.19
*/


/* ============================================================
   6. REGIONAL MANAGER PERFORMANCE
   ============================================================ */

SELECT
    P.PERSON,
    O.REGION,
    ROUND(SUM(O.SALES), 2) AS TOTAL_SALES,
    ROUND(SUM(O.PROFIT), 2) AS TOTAL_PROFIT,
    ROUND(SUM(O.PROFIT) * 100 / SUM(O.SALES), 2) AS PROFIT_MARGIN
FROM ORDERS O
JOIN PEOPLE P
    ON O.REGION = P.REGION
GROUP BY
    P.PERSON,
    O.REGION
ORDER BY PROFIT_MARGIN;

/*
KEY FINDING:
The South Region (managed by Cassandra Brandow) recorded the lowest
sales at $391,721.91), while the Central Region (managed by Kelly Williams)
generated the lowest profit at ($39,706.36)
*/


/* ============================================================
   7. TOP 3 PRODUCTS BY CUSTOMER SEGMENT
   ============================================================ */

WITH PRODUCT_SALES AS (
    SELECT
        SEGMENT,
        PRODUCT_NAME,
        SUM(SALES) AS TOTAL_SALES
    FROM ORDERS
    GROUP BY
        SEGMENT,
        PRODUCT_NAME
),
PRODUCT_RANKING AS (
    SELECT
        SEGMENT,
        PRODUCT_NAME,
        TOTAL_SALES,
        RANK() OVER (
            PARTITION BY SEGMENT
            ORDER BY TOTAL_SALES DESC
        ) AS PRODUCT_RANK
    FROM PRODUCT_SALES
)
SELECT
    SEGMENT,
    PRODUCT_NAME,
    ROUND(TOTAL_SALES, 2) AS TOTAL_SALES,
    PRODUCT_RANK
FROM PRODUCT_RANKING
WHERE PRODUCT_RANK <= 3
ORDER BY
    SEGMENT,
    PRODUCT_RANK;

/*
KEY FINDING:
Top selling product in--

Consumer Segment:
Canon imageCLASS 2200 Advanced Copier($32,899.91)

Corporate Segment:
Canon imageCLASS 2200 Advanced Copier($17,499.95)

Home Office Segment:
Cisco TelePresence System EX90 Videoconferencing Unit($22,638.48)
*/