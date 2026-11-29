USE olist_ecommerce;

SELECT
    ROUND(SUM(product_revenue), 2) AS total_revenue_BRL,

    COUNT(*) AS total_orders,

    COUNT(DISTINCT customer_unique_id)
        AS total_customers,

    ROUND(
        SUM(product_revenue) / COUNT(*), 2
    ) AS average_order_value,

    ROUND(
        100.0 * SUM(delivery_status = 'On Time') /
        NULLIF(SUM(delivery_status IN ('On Time', 'Late')), 0),
        2
    ) AS on_time_delivery_pct,

    ROUND(AVG(review_score), 2)
        AS average_review_score

FROM vw_order_analytics
WHERE order_status = 'delivered';



WITH monthly_sales AS (
    SELECT
        order_month,
        COUNT(*) AS total_orders,
        SUM(product_revenue) AS revenue
    FROM vw_order_analytics
    WHERE order_status = 'delivered'
    GROUP BY order_month
),

monthly_growth AS (
    SELECT
        order_month,
        total_orders,
        revenue,
        LAG(revenue) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    order_month,
    total_orders,
    ROUND(revenue, 2) AS revenue_BRL,
    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(
        100.0 * (revenue - previous_month_revenue) /
        NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_pct

FROM monthly_growth
ORDER BY order_month;



SELECT
    product_category,
    COUNT(*) AS units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(product_price), 2) AS revenue_BRL,

    DENSE_RANK() OVER (
        ORDER BY SUM(product_price) DESC
    ) AS revenue_rank

FROM vw_product_analytics
WHERE order_status = 'delivered'
GROUP BY product_category
ORDER BY revenue_BRL DESC
LIMIT 10;



SELECT
    customer_state,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_unique_id)
        AS total_customers,
    ROUND(SUM(product_revenue), 2) AS revenue_BRL,
    ROUND(AVG(product_revenue), 2) AS average_order_value

FROM vw_order_analytics
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY revenue_BRL DESC
LIMIT 10;




SELECT
    customer_city,
    customer_state,
    COUNT(*) AS total_orders,
    ROUND(SUM(product_revenue), 2) AS revenue_BRL

FROM vw_order_analytics
WHERE order_status = 'delivered'
GROUP BY customer_city, customer_state
ORDER BY revenue_BRL DESC
LIMIT 10;



SELECT
    p.payment_type,

    COUNT(*) AS payment_transactions,

    COUNT(DISTINCT p.order_id) AS total_orders,

    ROUND(
        SUM(CAST(p.payment_value AS DECIMAL(14,2))),
        2
    ) AS payment_amount_BRL,

    ROUND(
        100.0 * SUM(CAST(p.payment_value AS DECIMAL(14,2))) /
        NULLIF(
            SUM(SUM(CAST(p.payment_value AS DECIMAL(14,2))))
                OVER (),
            0
        ),
        2
    ) AS payment_share_pct

FROM order_payments p
JOIN orders o
    ON p.order_id = o.order_id

WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY payment_amount_BRL DESC;



WITH customer_orders AS (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS order_count,
        SUM(product_revenue) AS customer_revenue

    FROM vw_order_analytics
    WHERE order_status = 'delivered'
      AND NULLIF(TRIM(customer_unique_id), '') IS NOT NULL
    GROUP BY customer_unique_id
),

customer_segments AS (
    SELECT
        customer_unique_id,
        order_count,
        customer_revenue,

        CASE
            WHEN order_count = 1
                THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type

    FROM customer_orders
)

SELECT
    customer_type,
    COUNT(*) AS total_customers,

    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    ROUND(SUM(customer_revenue), 2)
        AS revenue_BRL,

    ROUND(AVG(customer_revenue), 2)
        AS avg_customer_spending

FROM customer_segments
GROUP BY customer_type;



SELECT
    delivery_status,
    COUNT(*) AS total_orders,
    COUNT(review_score) AS reviewed_orders,

    ROUND(AVG(delivery_days), 2)
        AS avg_delivery_days,

    ROUND(AVG(review_score), 2)
        AS avg_review_score,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN review_score <= 2 THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(review_score), 0),
        2
    ) AS low_review_pct

FROM vw_order_analytics

WHERE order_status = 'delivered'
AND delivery_status IN ('On Time', 'Late')

GROUP BY delivery_status;



SELECT
    MIN(product_price) AS minimum_price,
    MAX(product_price) AS maximum_price,
    ROUND(AVG(product_price), 2) AS average_price,
    MIN(freight_value) AS minimum_freight,
    MAX(freight_value) AS maximum_freight
FROM vw_product_analytics;