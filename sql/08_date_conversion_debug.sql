USE olist_ecommerce;

SELECT
    order_purchase_timestamp AS original_date,

    CAST(
        NULLIF(TRIM(order_purchase_timestamp), '')
        AS DATETIME
    ) AS cast_date,

    STR_TO_DATE(
        TRIM(order_purchase_timestamp),
        '%Y-%m-%d %H:%i:%s'
    ) AS parsed_date

FROM orders
LIMIT 5;


SELECT
    order_id,
    purchase_date,
    delivered_date,
    estimated_delivery_date,
    order_month,
    delivery_days,
    delivery_status
FROM vw_order_analytics
LIMIT 5;



SELECT
    COUNT(*) AS total_orders,
    COUNT(purchase_date) AS valid_purchase_dates,
    COUNT(delivered_date) AS valid_delivery_dates,
    COUNT(estimated_delivery_date) AS valid_estimated_dates
FROM vw_order_analytics;