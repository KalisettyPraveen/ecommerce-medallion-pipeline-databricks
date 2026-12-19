-- Check record counts

SELECT 'Bronze Customers' AS table_name,
       COUNT(*) AS total_records
FROM default.bronze_customers

UNION ALL

SELECT 'Silver Customers', COUNT(*)
FROM default.silver_customers

UNION ALL

SELECT 'Gold Sales', COUNT(*)
FROM default.gold_sales

UNION ALL

SELECT 'Gold Category Revenue', COUNT(*)
FROM default.gold_category_revenue;



-- duplicate primary keys

SELECT customer_id, COUNT(*)
FROM default.silver_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- Check NULL values

SELECT COUNT(*) AS missing_emails
FROM default.silver_customers
WHERE email IS NULL;


-- Check negative revenue

SELECT COUNT(*) AS invalid_sales
FROM default.gold_sales
WHERE net_sales < 0;

-- Check order totals

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM default.silver_orders
GROUP BY order_status;