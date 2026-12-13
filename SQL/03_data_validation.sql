-- PROJECT: Brazilian E-Commerce Analytics
-- DATASET: Olist Brazilian E-Commerce
-- FILE: 03_data_validation.sql
-- PURPOSE: Data Quality and Validation
USE olist_ecommerce;

-- Check Duplicate Records

SELECT
    customer_id,
    COUNT(*) AS total_records
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT
    order_id,
    COUNT(*) AS total_records
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT
    product_id,
    COUNT(*) AS total_records
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;
SELECT
    seller_id,
    COUNT(*) AS total_records
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

-- Check NULL Values

SELECT
    COUNT(*) AS total_customers,
    SUM(customer_city IS NULL) AS missing_city,
    SUM(customer_state IS NULL) AS missing_state,
    SUM(customer_zip_code_prefix IS NULL) AS missing_zip
FROM customers;

SELECT
    COUNT(*) AS total_orders,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(order_status IS NULL) AS missing_status,
    SUM(order_purchase_timestamp IS NULL) AS missing_purchase_date,
    SUM(order_delivered_customer_date IS NULL) AS missing_delivery_date
FROM orders;

SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS missing_category,
    SUM(product_weight_g IS NULL) AS missing_weight,
    SUM(product_length_cm IS NULL) AS missing_length,
    SUM(product_height_cm IS NULL) AS missing_height,
    SUM(product_width_cm IS NULL) AS missing_width
FROM products;

SELECT
    COUNT(*) AS total_sellers,
    SUM(seller_city IS NULL) AS missing_city,
    SUM(seller_state IS NULL) AS missing_state
FROM sellers;

-- Primary Key Validation

SELECT COUNT(*) AS missing_customer_ids
FROM customers
WHERE customer_id IS NULL;

SELECT COUNT(*) AS missing_order_ids
FROM orders
WHERE order_id IS NULL;

SELECT COUNT(*) AS missing_product_ids
FROM products
WHERE product_id IS NULL;

SELECT COUNT(*) AS missing_seller_ids
FROM sellers
WHERE seller_id IS NULL;

-- Foreign Key Validation

SELECT
    o.order_id,
    o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT
    oi.product_id,
    COUNT(*) AS total_records
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL
GROUP BY oi.product_id;

SELECT
    oi.seller_id,
    COUNT(*) AS total_records
FROM order_items oi
LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL
GROUP BY oi.seller_id;

SELECT
    op.order_id
FROM order_payments op
LEFT JOIN orders o
    ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

USE olist;


-- ------------------------------------------------------------
-- 5.1 CHECK INVALID ORDER DATES
-- Purpose: Check whether delivery dates occur before purchase.
-- ------------------------------------------------------------

SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;


-- ------------------------------------------------------------
-- 5.2 CHECK INVALID APPROVED DATES
-- Purpose: Approval should not happen before purchase.
-- ------------------------------------------------------------

SELECT
    order_id,
    order_purchase_timestamp,
    order_approved_at
FROM orders
WHERE order_approved_at < order_purchase_timestamp;


-- ------------------------------------------------------------
-- 5.3 CHECK INVALID SHIPPING DATES
-- Purpose: Check whether shipping happens before approval.
-- ------------------------------------------------------------

SELECT
    order_id,
    order_approved_at,
    order_delivered_carrier_date
FROM orders
WHERE order_delivered_carrier_date < order_approved_at;


-- ------------------------------------------------------------
-- 5.4 CHECK NEGATIVE PRODUCT PRICES
-- Purpose: Product prices should not be negative.
-- ------------------------------------------------------------

SELECT *
FROM order_items
WHERE price < 0;


-- ------------------------------------------------------------
-- 5.5 CHECK NEGATIVE SHIPPING COSTS
-- Purpose: Shipping costs should not be negative.
-- ------------------------------------------------------------

SELECT *
FROM order_items
WHERE freight_value < 0;


-- ------------------------------------------------------------
-- 5.6 CHECK NEGATIVE PAYMENT VALUES
-- Purpose: Payment values should not be negative.
-- ------------------------------------------------------------

SELECT *
FROM order_payments
WHERE payment_value < 0;


-- ------------------------------------------------------------
-- 5.7 CHECK NEGATIVE PRODUCT WEIGHTS
-- Purpose: Product weight should not be negative.
-- ------------------------------------------------------------

SELECT *
FROM products
WHERE product_weight_g < 0;


-- ------------------------------------------------------------
-- 5.8 CHECK INVALID PRODUCT DIMENSIONS
-- Purpose: Product dimensions should not be negative.
-- ------------------------------------------------------------

SELECT *
FROM products
WHERE product_length_cm < 0
   OR product_height_cm < 0
   OR product_width_cm < 0;


-- ------------------------------------------------------------
-- 5.9 CHECK INVALID REVIEW SCORES
-- Purpose: Olist review scores should be between 1 and 5.
-- ------------------------------------------------------------

SELECT *
FROM order_reviews
WHERE review_score < 1
   OR review_score > 5;


-- ------------------------------------------------------------
-- END OF DATE AND NUMERICAL VALIDATION
-- ------------------------------------------------------------

-- ------------------------------------------------------------
-- 6.1 CHECK ALL ORDER STATUSES
-- Purpose: Understand the different order statuses.
-- ------------------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ------------------------------------------------------------
-- 6.2 CHECK UNEXPECTED ORDER STATUSES
-- Purpose: Identify statuses outside known Olist categories.
-- ------------------------------------------------------------

SELECT *
FROM orders
WHERE order_status NOT IN (
    'created',
    'approved',
    'invoiced',
    'processing',
    'shipped',
    'delivered',
    'canceled',
    'unavailable'
);


-- ------------------------------------------------------------
-- 6.3 CHECK PAYMENT TYPES
-- Purpose: Identify all payment methods in the dataset.
-- ------------------------------------------------------------

SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;


-- ------------------------------------------------------------
-- 6.4 CHECK PAYMENT INSTALLMENTS
-- Purpose: Find zero or negative installment values.
-- ------------------------------------------------------------

SELECT *
FROM order_payments
WHERE payment_installments <= 0;


-- ------------------------------------------------------------
-- END OF ORDER STATUS VALIDATION
-- ------------------------------------------------------------

-- ============================================================
-- STEP 7: INVESTIGATION OF SHIPPING DATE ANOMALIES
-- ============================================================

-- 7.1 COUNT TOTAL SHIPPING DATE ANOMALIES
-- Purpose: Find how many orders have carrier dates
-- earlier than approval dates.

SELECT
    COUNT(*) AS invalid_shipping_records
FROM orders
WHERE order_delivered_carrier_date < order_approved_at;


-- 7.2 CHECK ANOMALIES BY ORDER STATUS
-- Purpose: Understand which order statuses contain
-- these unusual shipping date records.

SELECT
    order_status,
    COUNT(*) AS anomaly_count
FROM orders
WHERE order_delivered_carrier_date < order_approved_at
GROUP BY order_status
ORDER BY anomaly_count DESC;


-- 7.3 DISPLAY SAMPLE ANOMALOUS RECORDS
-- Purpose: Inspect actual timestamps and identify
-- the difference between approval and carrier dates.

SELECT
    order_id,
    order_status,
    order_approved_at,
    order_delivered_carrier_date,
    TIMESTAMPDIFF(
        HOUR,
        order_delivered_carrier_date,
        order_approved_at
    ) AS hours_difference
FROM orders
WHERE order_delivered_carrier_date < order_approved_at
ORDER BY hours_difference DESC
LIMIT 10;


-- 7.4 CHECK PAYMENT INSTALLMENT ANOMALIES
-- Purpose: Check whether zero installments are
-- limited to credit cards or appear in other methods.

SELECT
    payment_type,
    payment_installments,
    COUNT(*) AS total_records
FROM order_payments
WHERE payment_installments <= 0
GROUP BY payment_type, payment_installments;


-- ============================================================
-- END OF SHIPPING DATE INVESTIGATION
-- ============================================================



