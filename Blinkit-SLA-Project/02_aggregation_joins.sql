
-- ==========================================
-- BLINKIT AGGREGATION AND JOINS
-- ==========================================

-- 1. Overall compliance (10 minutes or less)
SELECT
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS overall_compliance
FROM orders;


-- 2. Overall compliance (strictly less than 10 minutes)
SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(delivery_minutes) FROM orders), 2
    ) AS strict_compliance
FROM orders
WHERE delivery_minutes < 10;


-- 3. Compliance by city
SELECT
    s.city,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders o
INNER JOIN dark_stores s
ON o.store_id = s.store_id
GROUP BY s.city;


-- 4. Compliance by cluster
SELECT
    s.cluster,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders o
INNER JOIN dark_stores s
ON o.store_id = s.store_id
GROUP BY s.cluster;


-- 5. Compliance by hour band
SELECT
    h.band,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders o
INNER JOIN hour_bands h
ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band;


-- 6. Compliance by category with HAVING
SELECT
    category,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000;


-- 7. Orders handled by each store using LEFT JOIN
SELECT
    s.store_name,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores s
LEFT JOIN orders o
ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name
ORDER BY orders_handled ASC;
