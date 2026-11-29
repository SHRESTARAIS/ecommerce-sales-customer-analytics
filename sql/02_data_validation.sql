-- Project: E-Commerce Sales & Customer Analytics
-- Step 1.4: Source-to-Target Data Validation

USE olist_ecommerce;

WITH record_counts AS (

    SELECT 'customers' AS table_name,
           99441 AS expected_count,
           COUNT(*) AS actual_count
    FROM customers

    UNION ALL

    SELECT 'orders', 99441, COUNT(*)
    FROM orders

    UNION ALL

    SELECT 'order_items', 112650, COUNT(*)
    FROM order_items

    UNION ALL

    SELECT 'order_payments', 103886, COUNT(*)
    FROM order_payments

    UNION ALL

    SELECT 'order_reviews', 99224, COUNT(*)
    FROM order_reviews

    UNION ALL

    SELECT 'products', 32951, COUNT(*)
    FROM products

    UNION ALL

    SELECT 'sellers', 3095, COUNT(*)
    FROM sellers

    UNION ALL

    SELECT 'geolocation', 1000163, COUNT(*)
    FROM geolocation

    UNION ALL

    SELECT 'category_translation', 71, COUNT(*)
    FROM category_translation
)

SELECT
    table_name,
    expected_count,
    actual_count,
    CAST(actual_count AS SIGNED) - expected_count
        AS difference,

    CASE
        WHEN actual_count = expected_count
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM record_counts;

