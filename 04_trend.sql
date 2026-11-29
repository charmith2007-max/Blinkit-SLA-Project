-- 1. Daily SLA compliance

SELECT
    order_date,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
GROUP BY order_date
ORDER BY order_date;
-- 2. First 7 days' compliance

SELECT
    'First 7 days' AS period,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
WHERE order_date BETWEEN '2026-10-05' AND '2026-10-11';
-- 3. Last 7 days' compliance

SELECT
    'Last 7 days' AS period,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
WHERE order_date BETWEEN '2026-10-26' AND '2026-11-01';
