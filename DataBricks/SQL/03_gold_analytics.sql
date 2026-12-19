-- Sales fact table

-- select * from default.gold_sales;

CREATE OR REPLACE TABLE
default.gold_sales AS

SELECT
    o.order_id,
    i.item_id,
    c.customer_id,
    c.full_name,
    c.city,
    p.product_id,
    p.product_name,
    p.category,
    o.order_date,
    o.channel,
    o.payment_method,
    o.order_status,

    i.quantity,
    i.unit_price,
    i.discount_pct,

    i.quantity * i.unit_price AS gross_sales,

    (i.quantity * i.unit_price)
        * i.discount_pct / 100 AS discount_amount,

    (i.quantity * i.unit_price)
        * (1 - i.discount_pct / 100) AS net_sales

FROM default.silver_orders o

INNER JOIN default.silver_customers c
    ON o.customer_id = c.customer_id

INNER JOIN default.silver_order_items i
    ON o.order_id = i.order_id

INNER JOIN default.silver_products p
    ON i.product_id = p.product_id;



-- Revenue by category


CREATE OR REPLACE TABLE
default.gold_category_revenue AS

SELECT
    category,
    SUM(quantity) AS total_quantity,
    SUM(gross_sales) AS gross_revenue,
    SUM(discount_amount) AS total_discount,
    SUM(net_sales) AS net_revenue

FROM default.gold_sales

GROUP BY category

ORDER BY net_revenue DESC;



-- Monthly sales

CREATE OR REPLACE TABLE
default.gold_monthly_sales AS

SELECT
    DATE_FORMAT(order_date, 'yyyy-MM') AS sales_month,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS total_quantity,

    ROUND(SUM(net_sales), 2) AS monthly_revenue,

    ROUND(
        SUM(net_sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value

FROM default.gold_sales

WHERE order_status != 'cancelled'

GROUP BY DATE_FORMAT(order_date, 'yyyy-MM')

ORDER BY sales_month;



-- Customer analytics

CREATE OR REPLACE TABLE
default.gold_customer_summary AS

SELECT
    customer_id,
    full_name,
    city,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(net_sales), 2) AS total_spending,
    ROUND(AVG(net_sales), 2) AS average_item_value

FROM default.gold_sales

WHERE order_status != 'cancelled'

GROUP BY customer_id, full_name, city;


-- Returns analytics

CREATE OR REPLACE TABLE
default.gold_returns_summary AS

SELECT
    p.category,
    r.return_reason,

    COUNT(*) AS total_return_records,

    SUM(
        CASE
            WHEN r.refund_amount IS NULL THEN 1
            ELSE 0
        END
    ) AS missing_refund_records,

    ROUND(SUM(r.refund_amount), 2) AS total_refunds

FROM default.silver_returns r

INNER JOIN default.silver_order_items i
    ON r.item_id = i.item_id

INNER JOIN default.silver_products p
    ON i.product_id = p.product_id

GROUP BY p.category, r.return_reason;