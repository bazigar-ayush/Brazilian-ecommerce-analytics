
USE olist_ecommerce;

-- =====================================================
-- Q17: TOTAL NUMBER OF SELLERS
-- Business question:
-- How many unique sellers are present in the dataset?
-- =====================================================

SELECT
    COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;


-- =====================================================
-- Q18: TOP 10 SELLERS BY REVENUE
-- Business question:
-- Which sellers generate the highest product revenue?
-- Revenue excludes freight.
-- =====================================================

SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- Q19: TOP 10 SELLERS BY NUMBER OF ITEMS SOLD
-- Business question:
-- Which sellers sell the highest quantity of items?
-- =====================================================

SELECT
    oi.seller_id,
    COUNT(*) AS items_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY items_sold DESC
LIMIT 10;


-- =====================================================
-- Q20: SELLER REVENUE BY STATE
-- Business question:
-- Which seller states generate the highest revenue?
-- =====================================================

SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN sellers s
    ON oi.seller_id = s.seller_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_state
ORDER BY total_revenue DESC;
