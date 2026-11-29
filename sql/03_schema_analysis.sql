USE olist_ecommerce;

SELECT
    'customers' AS table_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_ids
FROM customers

UNION ALL

SELECT 'orders',
    COUNT(*),
    COUNT(DISTINCT order_id)
FROM orders

UNION ALL

SELECT 'products',
    COUNT(*),
    COUNT(DISTINCT product_id)
FROM products

UNION ALL

SELECT 'sellers',
    COUNT(*),
    COUNT(DISTINCT seller_id)
FROM sellers

UNION ALL

SELECT 'order_items',
    COUNT(*),
    COUNT(DISTINCT order_id, order_item_id)
FROM order_items

UNION ALL

SELECT 'order_payments',
    COUNT(*),
    COUNT(DISTINCT order_id, payment_sequential)
FROM order_payments

UNION ALL

SELECT 'order_reviews',
    COUNT(*),
    COUNT(DISTINCT review_id)
FROM order_reviews

UNION ALL

SELECT 'category_translation',
    COUNT(*),
    COUNT(DISTINCT product_category_name)
FROM category_translation

UNION ALL

SELECT 'geolocation',
    COUNT(*),
    COUNT(DISTINCT geolocation_zip_code_prefix)
FROM geolocation;