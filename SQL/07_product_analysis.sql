
USE olist_ecommerce;

-- =====================================================
-- Q13: TOTAL NUMBER OF PRODUCTS
-- Business question:
-- How many unique products are available in the dataset?
-- =====================================================

SELECT
    COUNT(DISTINCT product_id) AS total_products
FROM products;


-- =====================================================
-- Q14: PRODUCTS BY CATEGORY
-- Business question:
-- Which product categories have the most products?
-- =====================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(DISTINCT p.product_id) AS total_products
FROM products p
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY total_products DESC
LIMIT 15;


-- =====================================================
-- Q15: TOP 10 CATEGORIES BY REVENUE
-- Business question:
-- Which product categories generate the highest revenue?
-- Revenue = product price only, for delivered orders.
-- =====================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        'Unknown'
    ) AS product_category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- Q16: TOP 10 BEST-SELLING CATEGORIES BY ORDER VOLUME
-- Business question:
-- Which categories appear most frequently in delivered orders?
-- Count = number of product items sold, not unique orders.
-- =====================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(*) AS items_sold
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY items_sold DESC
LIMIT 10;
