
-- Phase 2: Data Cleaning and Quality Checks

USE olist_ecommerce;

-- 1. Missing values

SELECT 'Missing customer IDs' AS quality_check,
       COUNT(*) AS affected_rows
FROM customers
WHERE customer_id IS NULL OR TRIM(customer_id) = ''

UNION ALL

SELECT 'Missing product categories', COUNT(*)
FROM products
WHERE product_category_name IS NULL
   OR TRIM(product_category_name) = ''

UNION ALL

SELECT 'Missing purchase dates', COUNT(*)
FROM orders
WHERE order_purchase_timestamp IS NULL
   OR TRIM(order_purchase_timestamp) = ''

UNION ALL

SELECT 'Missing delivery dates', COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL
   OR TRIM(order_delivered_customer_date) = ''

UNION ALL

SELECT 'Delivered orders missing delivery date', COUNT(*)
FROM orders
WHERE order_status = 'delivered'
AND (order_delivered_customer_date IS NULL
     OR TRIM(order_delivered_customer_date) = '')

UNION ALL

SELECT 'Missing review comments', COUNT(*)
FROM order_reviews
WHERE review_comment_message IS NULL
   OR TRIM(review_comment_message) = ''

UNION ALL

-- 2. Invalid numeric values

SELECT 'Invalid product prices', COUNT(*)
FROM order_items
WHERE price IS NULL
   OR price NOT REGEXP '^[0-9]+([.][0-9]+)?$'

UNION ALL

SELECT 'Invalid freight values', COUNT(*)
FROM order_items
WHERE freight_value IS NULL
   OR freight_value NOT REGEXP '^[0-9]+([.][0-9]+)?$'

UNION ALL

SELECT 'Invalid payment values', COUNT(*)
FROM order_payments
WHERE payment_value IS NULL
   OR payment_value NOT REGEXP '^[0-9]+([.][0-9]+)?$'

UNION ALL

SELECT 'Invalid review scores', COUNT(*)
FROM order_reviews
WHERE review_score IS NULL
   OR review_score NOT IN ('1','2','3','4','5')

UNION ALL

-- 3. Date format checks

SELECT 'Invalid purchase date format', COUNT(*)
FROM orders
WHERE NULLIF(TRIM(order_purchase_timestamp), '') IS NOT NULL
AND order_purchase_timestamp NOT REGEXP
'^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'

UNION ALL

-- 4. Referential integrity checks

SELECT 'Orders without matching customer', COUNT(*)
FROM orders o
WHERE NOT EXISTS (
    SELECT 1 FROM customers c
    WHERE c.customer_id = o.customer_id
)

UNION ALL

SELECT 'Order items without matching product', COUNT(*)
FROM order_items oi
WHERE NOT EXISTS (
    SELECT 1 FROM products p
    WHERE p.product_id = oi.product_id
);



-- Order status distribution

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- Price and freight distribution summary

SELECT
    MIN(CAST(price AS DECIMAL(12,2))) AS min_price,
    MAX(CAST(price AS DECIMAL(12,2))) AS max_price,
    ROUND(AVG(CAST(price AS DECIMAL(12,2))), 2)
        AS avg_price,
    MIN(CAST(freight_value AS DECIMAL(12,2)))
        AS min_freight,
    MAX(CAST(freight_value AS DECIMAL(12,2)))
        AS max_freight
FROM order_items;


-- Exact duplicate review rows

SELECT
    COUNT(*) AS total_review_rows,
    (
        SELECT COUNT(*)
        FROM (
            SELECT DISTINCT *
            FROM order_reviews
        ) AS unique_reviews
    ) AS distinct_review_rows
FROM order_reviews;