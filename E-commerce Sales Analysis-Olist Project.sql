                                            -- ============================================================
                                                          -- PROJECT: Olist Store Analysis
											-- ============================================================
                                            


-- Switch to use this database for all operations
USE Olist_Store_Project;
-- ============================================================
-- KPI 1: Weekday Vs Weekend Payment Statistics
-- ============================================================
SELECT 
    CASE 
        WHEN DAYOFWEEK(o.order_purchase_timestamp) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(op.payment_sequential) AS total_payments,
    SUM(op.payment_value) AS total_payment_value,
    AVG(op.payment_value) AS avg_payment_value
FROM orders o
JOIN order_payments op ON o.order_id = op.order_id
GROUP BY day_type;

-- ============================================================
-- KPI 2:Number of Orders with review score 5 and payment type as credit card.
-- ============================================================

SELECT 
    COUNT(o.order_id) AS orders_count
FROM  order_payments o
JOIN order_reviews orv ON o.order_id = orv.order_id
JOIN order_payments op ON o.order_id = op.order_id
WHERE orv.review_score = 5 
    AND op.payment_type = 'credit_card';
    
-- ============================================================
-- KPI 3: Average number of days taken for order_delivered_customer_date 
-- for pet_shop
-- ============================================================
SELECT
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)), 0) AS avg_delivery_days
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.product_category_name = 'pet_shop'
    AND order_delivered_customer_date IS NOT NULL;


-- ============================================================
-- KPI 4: Average price and payment values from customers of sao paulo city
-- ============================================================

-- Avg ITEM price for Sao Paulo customers
SELECT
    ROUND(AVG(oi.price), 1) AS avg_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_city = 'sao paulo';

-- Avg PAYMENT VALUE per order for Sao Paulo customers
SELECT
    ROUND(AVG(order_total), 0) AS avg_payment_value
FROM (
    SELECT
        op.order_id,
        SUM(op.payment_value) AS order_total
    FROM order_payments op
    JOIN orders o ON op.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE c.customer_city = 'sao paulo'
    GROUP BY op.order_id
) AS order_totals;
-- ============================================================
-- KPI 5: Relationship between shipping days vs review scores
-- ============================================================

SELECT 
    orv.review_score,
    round(AVG(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)),0) AS avg_shipping_days,
    MIN(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)) AS min_shipping_days,
    MAX(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)) AS max_shipping_days,
    COUNT(DISTINCT o.order_id) AS orders_count
FROM orders o
JOIN order_reviews orv ON o.order_id = orv.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
    AND o.order_purchase_timestamp IS NOT NULL
GROUP BY orv.review_score
ORDER BY orv.review_score;



------------------------------- END ----------------------------------------