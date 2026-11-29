-- Bloom & Burrow Garden Supplies: SQL analysis (Jan-Jun 2026, completed orders)
-- Test: first JOIN (orders + customers)

SELECT o.order_id, o.order_date, c.first_name, c.city
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
LIMIT 5;