
USE olist_ecommerce;

-- =====================================================
-- Q21: AVERAGE DELIVERY TIME
-- Business question:
-- How many days does Olist take to deliver an order?
-- =====================================================

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) / 24.0
        ),
        2
    ) AS avg_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


-- =====================================================
-- Q22: ON-TIME VS LATE DELIVERIES
-- Business question:
-- How many orders reached customers on or before
-- the estimated delivery date?
-- =====================================================

SELECT
    CASE
        WHEN order_delivered_customer_date
             <= order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM orders
         WHERE order_status = 'delivered'
           AND order_delivered_customer_date IS NOT NULL
           AND order_estimated_delivery_date IS NOT NULL),
        2
    ) AS percentage

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;


-- =====================================================
-- Q23: AVERAGE DELIVERY TIME BY CUSTOMER STATE
-- Business question:
-- Which states experience the longest delivery times?
-- =====================================================

SELECT
    c.customer_state,

    COUNT(o.order_id) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            ) / 24.0
        ),
        2
    ) AS avg_delivery_days

FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL

GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;


-- =====================================================
-- Q24: MONTHLY AVERAGE DELIVERY TIME
-- Business question:
-- Has delivery performance improved or worsened
-- over the months?
-- =====================================================

SELECT
    DATE_FORMAT(
        order_purchase_timestamp,
        '%Y-%m'
    ) AS purchase_month,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) / 24.0
        ),
        2
    ) AS avg_delivery_days

FROM orders

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL

GROUP BY purchase_month
ORDER BY purchase_month;
