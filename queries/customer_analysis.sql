USE ecommerce_db;

SELECT * FROM customers;

SELECT first_name , email FROM customers;

SELECT * FROM customers
WHERE state = 'Telanagana';

SELECT *
FROM Customers
WHERE gender = 'Female';

SELECT *
FROM Customers
WHERE signup_date > '2025-02-01';

SELECT *
FROM Customers
ORDER BY first_name;

SELECT COUNT(*) AS total_customers
FROM Customers;


SELECT
    state,
    COUNT(*) AS total_customers
FROM Customers
GROUP BY state;

SELECT
    gender,
    COUNT(*) AS total
FROM Customers
GROUP BY gender;

SELECT
    city,
    COUNT(*) AS total
FROM Customers
GROUP BY city
HAVING COUNT(*) > 1;

SELECT
    c.customer_id,
    c.first_name,
    o.order_id,
    o.order_date,
    o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_id,
    c.first_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name;
    
SELECT
    c.customer_id,
    c.first_name
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    c.customer_id,
    c.first_name,
    SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name;
    
SELECT
    AVG(total_amount) AS average_order_value
FROM Orders;

SELECT
    MIN(total_amount) AS lowest_order
FROM Orders;


SELECT *
FROM Orders
WHERE status = 'Delivered';

SELECT *
FROM Orders
WHERE status = 'Cancelled';

