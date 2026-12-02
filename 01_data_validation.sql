
--DATA VALIDATION

-- 01. Total record count verfication.

SELECT
 'Orders' AS table_name,
  COUNT(*) as total_rows 
FROM orders

UNION ALL

SELECT 'People',
      count(*)
FROM people

UNION ALL 

SELECT 'Return',
     count(*)
FROM return;

/*
KEY FINDING:
Orders: 9,994 | People: 4 | Returns: 296 records verified.
*/

