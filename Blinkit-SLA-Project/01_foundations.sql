
-- ==========================================
-- BLINKIT SQL FOUNDATIONS
-- ==========================================

-- 1. WHERE: Find Mumbai stores
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';


-- 2. DISTINCT: Find unique clusters
SELECT DISTINCT cluster
FROM dark_stores;


-- 3. LIKE: Find stores starting with Powai
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';


-- 4. ORDER BY and LIMIT: Five slowest deliveries
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;


-- 5. BETWEEN: Deliveries taking 11 to 15 minutes
SELECT *
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15
AND status = 'Delivered';


-- 6. IS NULL: Find orders without delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;


-- 7. AS: Calculate minutes over SLA
SELECT
    order_id,
    delivery_minutes,
    delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';
