use ecommerce_db;
SELECT
    product_name,
    price
FROM Products
WHERE price >
(
    SELECT AVG(price)
    FROM Products
);

SELECT
    c.customer_id,
    c.first_name,
    SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
GROUP BY
    c.customer_id,
    c.first_name
HAVING SUM(o.total_amount)>
(
    SELECT AVG(total_amount)
    FROM Orders
);

SELECT
    product_name
FROM Products
WHERE product_id NOT IN
(
    SELECT product_id
    FROM Reviews
);

WITH CustomerSpending AS
(
SELECT
customer_id,
SUM(total_amount) total_spent
FROM Orders
GROUP BY customer_id
)

SELECT *
FROM CustomerSpending;


WITH CustomerSpending AS
(
SELECT
customer_id,
SUM(total_amount) total_spent
FROM Orders
GROUP BY customer_id
)

SELECT *
FROM CustomerSpending
WHERE total_spent>50000;

SELECT
product_name,
price,

ROW_NUMBER() OVER
(
ORDER BY price DESC
) AS Row_Num

FROM Products;


SELECT

product_name,

price,

RANK() OVER
(
ORDER BY price DESC
)

AS Product_Rank

FROM Products;

SELECT

product_name,

price,

DENSE_RANK() OVER
(
ORDER BY price DESC
)

AS DenseRank

FROM Products;

SELECT

seller_name,

SUM(oi.quantity*oi.unit_price) revenue,

RANK() OVER
(
ORDER BY SUM(oi.quantity*oi.unit_price) DESC
)

SellerRank

FROM Sellers s

JOIN Products p
ON s.seller_id=p.seller_id

JOIN Order_Items oi
ON p.product_id=oi.product_id

GROUP BY seller_name;

SELECT

order_date,

SUM(total_amount) daily_sales,

SUM(total_amount)
OVER
(
ORDER BY order_date
)

Running_Total

FROM Orders
GROUP BY order_date;

SELECT

order_date,

total_amount,

LAG(total_amount)
OVER
(
ORDER BY order_date
)

Previous_Order

FROM Orders;

SELECT

order_date,

total_amount,

LEAD(total_amount)
OVER
(
ORDER BY order_date
)

Next_Order

FROM Orders;

SELECT

customer_id,

order_date,

total_amount,

SUM(total_amount)

OVER
(
PARTITION BY customer_id
)

Customer_Total

FROM Orders;

SELECT *

FROM

(
SELECT

product_name,

SUM(quantity) total_sales,

DENSE_RANK()

OVER
(
ORDER BY SUM(quantity) DESC
)

RankNo

FROM Products p

JOIN Order_Items oi

ON p.product_id=oi.product_id

GROUP BY product_name

) x

WHERE RankNo<=3;

SELECT

YEAR(order_date) Year,

MONTH(order_date) Month,

SUM(total_amount) Revenue

FROM Orders

GROUP BY

YEAR(order_date),

MONTH(order_date)

ORDER BY

Year,

Month;


