# Level 1: Basics
-- 1. SELECT with column names--
use avinash;
SELECT customer_id, name, email
FROM customers;

-- 2. SELECT * (all columns)

SELECT * FROM customers;

-- 3. DISTINCT keyword 
SELECT DISTINCT category
FROM products;

-- WHERE clause
-- Comparison operators (=, !=, <, >, <=, >=)

SELECT * FROM customers
WHERE customer_id = 5;

SELECT * FROM customers
WHERE customer_id != 5;

SELECT * FROM products
WHERE price > 500;

SELECT * FROM products
WHERE price < 1000;

SELECT * FROM products
WHERE price <= 1000;

 -- BETWEEN, IN, NOT IN, LIKE 
SELECT * FROM products
WHERE price BETWEEN 500 AND 1000;

SELECT * FROM customers
WHERE customer_id IN (1,5,10);

SELECT * FROM customers
WHERE customer_id NOT IN (1,5,10);

SELECT * FROM customers
WHERE name LIKE 'A%';

-- 5 : Logical Operators--
SELECT * FROM products
WHERE price > 500
AND stock_quantity > 10;

SELECT * FROM products
WHERE category='Books'
OR category='Electronics';

SELECT *FROM products
WHERE NOT category='Books';

-- 6. Sorting: ORDER BY (ASC/DESC)
SELECT *
FROM products
ORDER BY price ASC;

SELECT *
FROM products
ORDER BY price DESC;

-- 7. LIMIT / TOP (based on RDBMS)

SELECT * FROM products
LIMIT 5;

-- Level 2: Filtering and Formatting--
-- 8. Using IS NULL / IS NOT NULL

SELECT * FROM customers
WHERE phone IS NULL;

SELECT * FROM customers
WHERE phone IS NOT NULL;

-- 9. Aliases: AS for columns and tables-

SELECT
name AS Customer_Name,
email AS Email_Address
FROM customers;

-- 10. Simple arithmetic operations in SELECT

SELECT
product_id,
price,
price + 100 AS New_Price
FROM products;

SELECT
name,
price,
price * 0.90 AS Discount_Price
FROM products;

-- 11. Column concatenation (e.g., first name + last name)

SELECT 
CONCAT(name, ' - ', email) AS Customer_Details
FROM customers;

-- 12. Formatting date/time columns (e.g., DATE(order_date))

SELECT
customer_id,
name,
DATE(created_at) AS Joining_Date
FROM customers;

-- Level 3: Aggregations

-- 13. Aggregate functions:
-- ● COUNT()-- 

SELECT COUNT(*) AS Total_Customers
FROM customers;

-- SUM() 

SELECT SUM(total_amount) AS Total_Sales
FROM orders;

-- AVG() 

SELECT AVG(price) AS Average_Price
FROM products;

-- MAX()

SELECT MAX(price) AS Highest_Price
FROM products;

-- MIN()

SELECT MIN(price) AS Lowest_Price
FROM products;

-- 14. GROUP BY clause

SELECT category,
COUNT(*) AS Total_Product
FROM products
GROUP BY category;

-- 15. HAVING vs WHERE

SELECT customer_id,
COUNT(order_id) AS Total_Orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 2;

SELECT *
FROM products
WHERE price > 1000;

-- 16. GROUP BY with multiple columns

SELECT
customer_id,
status,
COUNT(*) AS Orders
FROM orders
GROUP BY customer_id, status;

-- Level 4: Multi-Table Queries (JOINS)
-- 17. INNER JOIN

SELECT c.customer_id,
       c.name,
       o.order_id,
       o.order_date
FROM customers as c
INNER JOIN orders as o
ON c.customer_id = o.customer_id;

-- 18. LEFT JOIN

SELECT c.customer_id,
       c.name,
       o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- 19. RIGHT JOIN

SELECT c.customer_id,
       c.name,
       o.order_id
FROM customers as c
RIGHT JOIN orders as o
ON c.customer_id = o.customer_id;

-- 20. FULL OUTER JOIN

SELECT c.customer_id,
       c.name,
       o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id

UNION

SELECT c.customer_id,
       c.name,
       o.order_id
FROM customers as c
RIGHT JOIN orders as o
ON c.customer_id = o.customer_id;

-- 21. SELF JOIN

CREATE TABLE employees 
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    manager_id INT
);
INSERT INTO employees (employee_id, employee_name, manager_id)
VALUES
(1, 'Rahul', NULL),   -- Rahul किसी का Manager नहीं, वही Top Manager है
(2, 'Amit', 1),
(3, 'Priya', 1),
(4, 'Rohit', 2),
(5, 'Neha', 2),
(6, 'Karan', 3);

SELECT * FROM employees;

-- self join 

SELECT
e.employee_id,
e.employee_name AS Employee,
m.employee_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- 22. Multiple JOIN

SELECT
c.name,
o.order_id,
p.name,
oi.quantity,
pay.amount_paid
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
JOIN products p
ON oi.product_id=p.product_id
JOIN payments pay
ON o.order_id=pay.order_id;

-- Level 5: Subqueries (Inner Queries)
-- 23. Scalar subquery in SELECT

SELECT
    name,
    (SELECT COUNT(*) FROM orders) AS Total_Orders
FROM customers;

-- 24. Subquery in WHERE

SELECT *
FROM products
WHERE price >
(
    SELECT AVG(price)
    FROM products
);

-- 25. Subquery in FROM

SELECT *
FROM
(
    SELECT
        customer_id,
        COUNT(order_id) AS Total_Orders
    FROM orders
    GROUP BY customer_id
) AS OrderSummary;

-- 26. EXISTS , those customers who gave orders

SELECT *
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM orders as o
    WHERE o.customer_id = c.customer_id
);

-- NOT EXISTS , those customers who not gave orders

SELECT *
FROM customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM orders as o
    WHERE o.customer_id = c.customer_id
);


-- Level 6: Set Operations

-- 27. UNION / UNION ALL

SELECT customer_id
FROM customers

UNION

SELECT customer_id
FROM product_reviews;

-- UNION ALL

SELECT customer_id
FROM customers

UNION ALL

SELECT customer_id
FROM product_reviews;

-- 28. INTERSECT

SELECT customer_id
FROM customers

INTERSECT

SELECT customer_id
FROM product_reviews;

 -- EXCEPT
 
 SELECT customer_id
FROM customers

EXCEPT

SELECT customer_id
FROM product_reviews;
