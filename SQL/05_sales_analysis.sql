USE olist_ecommerce;

-- Q5: YEAR-WISE REVENUE
-- How did Olist's revenue change from year to year?
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS shipping_revenue,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY sales_year;


-- =====================================================
-- Q6: MONTHLY DELIVERED ORDER COUNT
-- Business question:
-- How many delivered orders did Olist receive each month?
-- =====================================================

SELECT
    DATE_FORMAT(
        order_purchase_timestamp, '%Y-%m'
    ) AS sales_month,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'delivered'
GROUP BY DATE_FORMAT(
    order_purchase_timestamp, '%Y-%m'
)
ORDER BY sales_month;


-- =====================================================
-- Q7: SALES BY DAY OF THE WEEK
-- Business question:
-- Which weekdays generate the highest sales?
-- =====================================================

SELECT
    DAYNAME(o.order_purchase_timestamp) AS weekday,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        SUM(oi.price + oi.freight_value), 2
    ) AS total_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    DAYOFWEEK(o.order_purchase_timestamp),
    DAYNAME(o.order_purchase_timestamp)
ORDER BY DAYOFWEEK(o.order_purchase_timestamp);


-- =====================================================
-- Q8: TOP 10 HIGHEST-VALUE DELIVERED ORDERS
-- Business question:
-- Which orders generated the highest sales value?
-- =====================================================

SELECT
    oi.order_id,
    COUNT(*) AS total_items,
    ROUND(SUM(oi.price), 2) AS product_value,
    ROUND(SUM(oi.freight_value), 2) AS shipping_value,
    ROUND(
        SUM(oi.price + oi.freight_value), 2
    ) AS total_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.order_id
ORDER BY total_order_value DESC
LIMIT 10;
