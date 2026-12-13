
USE olist_ecommerce;

-- =====================================================
-- Q25: PAYMENT METHOD ANALYSIS
-- Business question:
-- Which payment methods are most commonly used?
-- =====================================================

SELECT
    payment_type,
    COUNT(*) AS payment_records,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- =====================================================
-- Q26: AVERAGE INSTALLMENTS BY PAYMENT METHOD
-- Business question:
-- How do installment patterns differ by payment type?
-- =====================================================

SELECT
    payment_type,
    COUNT(*) AS payment_records,
    ROUND(AVG(payment_installments), 2) AS avg_installments,
    MIN(payment_installments) AS min_installments,
    MAX(payment_installments) AS max_installments
FROM order_payments
GROUP BY payment_type
ORDER BY avg_installments DESC;


-- =====================================================
-- Q27: CUSTOMER REVIEW SCORE DISTRIBUTION
-- Business question:
-- How do customers rate their shopping experience?
-- =====================================================

SELECT
    review_score,
    COUNT(*) AS total_reviews,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_reviews),
        2
    ) AS review_percentage

FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;


-- =====================================================
-- Q28: REVIEW SCORE VS DELIVERY PERFORMANCE
-- Business question:
-- Do late deliveries receive different customer ratings?
-- =====================================================

SELECT
    CASE
        WHEN o.order_delivered_customer_date
             <= o.order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,

    COUNT(*) AS total_reviews,

    ROUND(AVG(r.review_score), 2) AS avg_review_score

FROM orders o
JOIN order_reviews r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY delivery_status
ORDER BY avg_review_score DESC;
