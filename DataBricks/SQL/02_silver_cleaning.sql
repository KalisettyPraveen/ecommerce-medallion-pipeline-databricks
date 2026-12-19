-- clean customers

CREATE OR REPLACE TABLE
default.silver_customers AS

SELECT
    customer_id,
    TRIM(full_name) AS full_name,
    LOWER(TRIM(email)) AS email,
    TRIM(city) AS city,
    TRIM(state) AS state,
    city_tier,
    TO_DATE(signup_date) AS signup_date,
    CASE
        WHEN is_prime = 1 THEN 'Yes'
        ELSE 'No'
    END AS prime_status

FROM default.bronze_customers;

select * from default.silver_customers;

-- clean orders

CREATE OR REPLACE TABLE
default.silver_orders AS

SELECT
    order_id,
    customer_id,
    TO_DATE(order_date) AS order_date,
    LOWER(TRIM(channel)) AS channel,
    UPPER(TRIM(payment_method)) AS payment_method,

    COALESCE(
        NULLIF(TRIM(coupon_code), ''),
        'NO_COUPON'
    ) AS coupon_code,

    LOWER(TRIM(status)) AS order_status,

    TO_DATE(delivered_date) AS delivered_date

FROM default.bronze_orders;

select * from default.silver_orders;


-- clean products

CREATE OR REPLACE TABLE
default.silver_products AS

SELECT
    product_id,
    TRIM(category) AS category,
    TRIM(product_name) AS product_name,
    CAST(list_price AS DECIMAL(12,2)) AS list_price,
    TRIM(seller_city) AS seller_city,
    TO_DATE(launched_on) AS launched_on

FROM default.bronze_products;

select * from default.silver_products;

-- clean order items

CREATE OR REPLACE TABLE
default.silver_order_items AS

SELECT
    item_id,
    order_id,
    product_id,
    quantity,
    CAST(unit_price AS DECIMAL(12,2)) AS unit_price,
    CAST(discount_pct AS DECIMAL(5,2)) AS discount_pct

FROM default.bronze_order_items

WHERE quantity > 0
  AND discount_pct BETWEEN 0 AND 100;

select * from default.silver_order_items;

-- clean returns

CREATE OR REPLACE TABLE
default.silver_returns AS

SELECT
    return_id,
    item_id,
    TRIM(reason) AS return_reason,
    TO_DATE(requested_date) AS requested_date,
    CAST(refund_amount AS DECIMAL(12,2)) AS refund_amount,

    CASE
        WHEN refund_amount IS NULL THEN 'Missing'
        ELSE 'Available'
    END AS refund_status

FROM default.bronze_returns;

select * from default.silver_returns;