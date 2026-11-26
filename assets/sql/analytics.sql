-- Run after shop_demo.sql
SELECT order_date, SUM(amount) AS revenue FROM orders GROUP BY order_date ORDER BY order_date;
SELECT c.name, SUM(o.amount) AS revenue FROM customers c JOIN orders o ON c.customer_id=o.customer_id GROUP BY c.customer_id,c.name ORDER BY revenue DESC;
