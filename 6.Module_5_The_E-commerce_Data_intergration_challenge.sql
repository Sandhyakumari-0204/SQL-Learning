CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(50),
    country       VARCHAR(50)
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(50),
    price        DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,          -- NULL for guest checkouts
    product_id  INT,
    order_date  DATE
);

INSERT INTO customers VALUES
(1, 'Alice Smith', 'USA'),
(2, 'Bob Jones', 'Canada'),
(3, 'Charlie Brown', 'UK'),   -- has never placed an order
(4, 'Diana Prince', 'USA');   -- has never placed an order

INSERT INTO products VALUES
(101, 'Laptop', 1200.00),
(102, 'Smartphone', 800.00),
(103, 'Wireless Headphones', 150.00),
(104, 'Tablet', 400.00);      -- has never been ordered

INSERT INTO orders VALUES
(5001, 1, 101, '2026-06-01'),     -- Alice bought Laptop
(5002, 2, 102, '2026-06-02'),     -- Bob bought Smartphone
(5003, 1, 103, '2026-06-03'),     -- Alice bought Headphones
(5004, NULL, 101, '2026-06-04');  -- guest checkout bought Laptop

--Task 1: Active Order Dispatch (INNER JOIN)
--only matching customers and products are returned.
--Guest checkouts are excluded because customer_id is NULL

SELECT 
  o.order_id,
  c.customer_name,
  p.product_name
FROM orders AS o
INNER JOIN customers AS c
  ON o.customer_id=c.customer_id
INNER JOIN products AS p
  ON o.product_id=p.product_id;
 
--Task 2: Marketing Churn Analysis (LEFT JOIN)
--all customers are returned.
--Customers without order show NULL in order_id
SELECT
 c.customer_name,
 o.order_id
FROM customers AS c
LEFT JOIN orders AS  o
 ON c.customer_id=o.customer_id;


--Task 3: Inventory Audit (RIGHT JOIN)
--all products are returned.
--products without orders show NULL in order_id.
SELECT 
  p.product_name,
  o.order_id
FROM orders AS o
RIGHT JOIN  products AS p
  ON o.product_id=p.product_id;

--Task 4: The System Health Check (FULL OUTER JOIN)
--all customers and order are returned.
--inactive customers and guest checkouts show NULL values.
SELECT 
  c.customer_name,
  o.order_id
FROM customers AS c
FULL OUTER JOIN orders AS O
  ON c.customer_id=o.customer_id;


--Task 5: The "Glitch" Finder (CROSS JOIN)
--Part A: Write a CROSS JOIN to show all possible customer-to-product combinations.
SELECT 
  c.customer_name,
  p.product_name
FROM customers AS c
CROSS JOIN products AS p;

--Part B: How many total rows did this query generate, and why?
--Total rows 16 because calculation is 4*4 =16
--why 16  rows-CROSS JOIN combines every customer with ever product.
--Each customer gets matched with all four products.