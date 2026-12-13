
USE olist_ecommerce;

-- =====================================================
-- Q29: REPEAT CUSTOMER RATE
-- Business question:
-- What percentage of unique customers placed
-- more than one order?
-- =====================================================

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN total_orders > 1 THEN 1 ELSE 0 END
    ) AS repeat_customers,

    ROUND(
        SUM(
            CASE WHEN total_orders > 1 THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage

FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_order_summary;


-- =====================================================
-- Q30: AVERAGE ORDER VALUE BY PAYMENT METHOD
-- Business question:
-- Which payment method has the highest average
-- payment value per unique order?
-- =====================================================

SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        SUM(payment_value) / COUNT(DISTINCT order_id),
        2
    ) AS avg_payment_per_order

FROM order_payments

GROUP BY payment_type
ORDER BY avg_payment_per_order DESC;


-- =====================================================
-- Q31: REVENUE CONTRIBUTION BY PRODUCT CATEGORY
-- Business question:
-- What percentage of total product revenue
-- does each top category contribute?
-- =====================================================

SELECT
    category,
    ROUND(category_revenue, 2) AS category_revenue,

    ROUND(
        category_revenue * 100.0 /
        SUM(category_revenue) OVER (),
        2
    ) AS revenue_percentage

FROM (
    SELECT
        COALESCE(
            t.product_category_name_english,
            'Unknown'
        ) AS category,

        SUM(oi.price) AS category_revenue

    FROM order_items oi

    JOIN orders o
        ON oi.order_id = o.order_id

    JOIN products p
        ON oi.product_id = p.product_id

    LEFT JOIN category_translation t
        ON p.product_category_name = t.product_category_name

    WHERE o.order_status = 'delivered'

    GROUP BY category
) AS category_summary

ORDER BY category_revenue DESC
LIMIT 10;


-- =====================================================
-- Q32: SELLER AVERAGE ORDER VALUE
-- Business question:
-- Which top 10 sellers have the highest average
-- product revenue per order?
-- =====================================================

SELECT
    oi.seller_id,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    ROUND(SUM(oi.price), 2) AS total_revenue,

    ROUND(
        SUM(oi.price) / COUNT(DISTINCT oi.order_id),
        2
    ) AS avg_revenue_per_order

FROM order_items oi

JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY oi.seller_id

HAVING COUNT(DISTINCT oi.order_id) >= 100

ORDER BY avg_revenue_per_order DESC

LIMIT 10;


-- =====================================================
-- Q33: DELIVERY DELAY VS CUSTOMER SATISFACTION
-- Business question:
-- How does the number of delivery-delay days
-- relate to customer review scores?
-- =====================================================

SELECT
    CASE
        WHEN o.order_delivered_customer_date
             <= o.order_estimated_delivery_date
        THEN 'On Time'

        ELSE 'Late'
    END AS delivery_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        AVG(r.review_score),
        2
    ) AS avg_review_score,

    ROUND(
        AVG(
            GREATEST(
                0,
                DATEDIFF(
                    o.order_delivered_customer_date,
                    o.order_estimated_delivery_date
                )
            )
        ),
        2
    ) AS avg_delay_days

FROM orders o

JOIN order_reviews r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY delivery_status;
