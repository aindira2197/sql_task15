SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) > 1000
UNION ALL
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
WHERE orders.order_date BETWEEN '2020-01-01' AND '2020-12-31'
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) < 500
INTERSECT
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) BETWEEN 1000 AND 5000
UNION
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id
WHERE products.product_category = 'Electronics'
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) > 2000
EXCEPT
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
WHERE orders.order_date < '2019-01-01'
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) < 1000
UNION ALL
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN employees ON orders.employee_id = employees.employee_id
WHERE employees.employee_name = 'John Smith'
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) BETWEEN 500 AND 2000
INTERSECT
SELECT orders.order_id, customers.customer_name, SUM(orders.order_total) AS total_order
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id
WHERE products.product_category = 'Clothing'
GROUP BY orders.order_id, customers.customer_name
HAVING SUM(orders.order_total) > 1000