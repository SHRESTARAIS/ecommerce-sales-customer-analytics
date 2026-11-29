
USE olist_ecommerce;

CREATE OR REPLACE VIEW vw_order_analytics AS

WITH payment_summary AS (
    SELECT
        order_id,
        SUM(CAST(payment_value AS DECIMAL(14,2)))
            AS total_payment
    FROM order_payments
    GROUP BY order_id
),

item_summary AS (
    SELECT
        order_id,
        COUNT(*) AS total_items,
        SUM(CAST(price AS DECIMAL(14,2)))
            AS product_revenue,
        SUM(CAST(freight_value AS DECIMAL(14,2)))
            AS freight_cost
    FROM order_items
    GROUP BY order_id
),

review_summary AS (
    SELECT
        order_id,
        AVG(CAST(review_score AS UNSIGNED))
            AS avg_review_score
    FROM order_reviews
    GROUP BY order_id
)

SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_status,

    STR_TO_DATE(
        TRIM(o.order_purchase_timestamp),
        '%Y-%m-%d %H:%i:%s'
    ) AS purchase_date,

    STR_TO_DATE(
        NULLIF(TRIM(o.order_delivered_customer_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS delivered_date,

    STR_TO_DATE(
        NULLIF(TRIM(o.order_estimated_delivery_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS estimated_delivery_date,

    DATE_FORMAT(
        STR_TO_DATE(
            TRIM(o.order_purchase_timestamp),
            '%Y-%m-%d %H:%i:%s'
        ), '%Y-%m'
    ) AS order_month,

    YEAR(
        STR_TO_DATE(
            TRIM(o.order_purchase_timestamp),
            '%Y-%m-%d %H:%i:%s'
        )
    ) AS order_year,

    COALESCE(i.total_items, 0) AS total_items,
    i.product_revenue,
    i.freight_cost,
    p.total_payment,

    ROUND(r.avg_review_score, 2) AS review_score,

    DATEDIFF(
        STR_TO_DATE(
            NULLIF(TRIM(o.order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ),
        STR_TO_DATE(
            TRIM(o.order_purchase_timestamp),
            '%Y-%m-%d %H:%i:%s'
        )
    ) AS delivery_days,

    DATEDIFF(
        STR_TO_DATE(
            NULLIF(TRIM(o.order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ),
        STR_TO_DATE(
            NULLIF(TRIM(o.order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        )
    ) AS delay_days,

    CASE
        WHEN o.order_status <> 'delivered'
            THEN 'Not Delivered'

        WHEN STR_TO_DATE(
            NULLIF(TRIM(o.order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) IS NULL
        OR STR_TO_DATE(
            NULLIF(TRIM(o.order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) IS NULL
            THEN 'Unknown'

        WHEN DATE(STR_TO_DATE(
            TRIM(o.order_delivered_customer_date),
            '%Y-%m-%d %H:%i:%s'
        )) <= DATE(STR_TO_DATE(
            TRIM(o.order_estimated_delivery_date),
            '%Y-%m-%d %H:%i:%s'
        ))
            THEN 'On Time'

        ELSE 'Late'
    END AS delivery_status

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id

LEFT JOIN payment_summary p
    ON o.order_id = p.order_id

LEFT JOIN item_summary i
    ON o.order_id = i.order_id

LEFT JOIN review_summary r
    ON o.order_id = r.order_id;
    
    
    
    
    
  SELECT
    COUNT(*) AS total_orders,
    COUNT(purchase_date) AS valid_purchase_dates,
    COUNT(delivered_date) AS valid_delivery_dates,
    COUNT(estimated_delivery_date) AS valid_estimated_dates
FROM vw_order_analytics;

SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM vw_order_analytics
GROUP BY delivery_status;  
