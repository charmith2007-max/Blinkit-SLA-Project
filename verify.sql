-- Count total stores
SELECT COUNT(*) FROM dark_stores;

-- Count total hour bands
SELECT COUNT(*) FROM hour_bands;

-- Count total orders
SELECT COUNT(*) FROM orders;

-- Count orders by status
SELECT status, COUNT(*)
FROM orders
GROUP BY status;
