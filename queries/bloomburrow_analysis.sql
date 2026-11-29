-- Bloom & Burrow Garden Supplies: SQL analysis (Jan-Jun 2026, completed orders)
-- Test: first JOIN (orders + customers)

SELECT o.order_id, o.order_date, c.first_name, c.city
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
LIMIT 5;

-- CHECK: total completed orders and revenue
SELECT COUNT(DISTINCT o.order_id) AS orders,
	   ROUND(SUM(oi.quantity * oi.unit_price),2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.status = 'Completed';
