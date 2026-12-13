USE olist_ecommerce;

-- Compare delivery performance using one row per order

WITH delivery_data AS (
    SELECT
        order_id,
        order_delivered_customer_date,
        order_estimated_delivery_date,

        CASE
            WHEN order_delivered_customer_date
                 <= order_estimated_delivery_date
            THEN 'On Time'
            ELSE 'Late'
        END AS delivery_status,

        CASE
            WHEN order_delivered_customer_date
                 > order_estimated_delivery_date
            THEN TIMESTAMPDIFF(
                DAY,
                order_estimated_delivery_date,
                order_delivered_customer_date
            )
            ELSE 0
        END AS delay_days

    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
),

review_data AS (
    SELECT
        order_id,
        AVG(review_score) AS avg_review_score
    FROM order_reviews
    GROUP BY order_id
)

SELECT
    d.delivery_status,
    COUNT(*) AS total_orders,
    COUNT(r.order_id) AS orders_with_reviews,
    ROUND(AVG(r.avg_review_score), 2) AS average_review_score,
    ROUND(AVG(d.delay_days), 2) AS average_delay_days
FROM delivery_data d
LEFT JOIN review_data r
    ON d.order_id = r.order_id
GROUP BY d.delivery_status;