
USE olist_ecommerce;

-- =====================================================
-- Q9: TOTAL UNIQUE CUSTOMERS
-- Business question:
-- How many unique customers has Olist served?
-- =====================================================

SELECT
    COUNT(DISTINCT customer_unique_id) AS total_unique_customers
FROM customers;


-- =====================================================
-- Q10: CUSTOMERS BY STATE
-- Business question:
-- Which Brazilian states have the highest customer base?
-- =====================================================

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;


-- =====================================================
-- Q11: TOP 10 CITIES BY CUSTOMER COUNT
-- Business question:
-- Which cities contribute the most customers?
-- =====================================================

SELECT
    customer_city,
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_city, customer_state
ORDER BY total_customers DESC
LIMIT 10;


-- =====================================================
-- Q12: REPEAT CUSTOMERS
-- Business question:
-- How many customers have placed more than one order?
-- =====================================================

SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(DISTINCT o.order_id) > 1
) AS customer_orders;
