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

-- Q1. Revenue by product category
SELECT p.category, ROUND(SUM(oi.quantity * oi.unit_price),2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
JOIN products AS p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY revenue DESC;

-- CHECK Q1: total revenue after joining products
SELECT ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
JOIN products AS p on oi.product_id = p.product_id
WHERE o.status = 'Completed';

-- CHECK Q1: order lines whose product_id is not in products
SELECT oi.product_id,
       COUNT(*) AS lines,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
LEFT JOIN products AS p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
  AND p.product_id IS NULL
GROUP BY oi.product_id;

