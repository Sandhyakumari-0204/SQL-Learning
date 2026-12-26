CREATE TABLE store_transactions (
    transaction_id INT PRIMARY KEY,
    store_id INT NOT NULL,
    region_id INT NOT NULL,
    sales_amount NUMERIC(10, 2) NOT NULL,
    transaction_status VARCHAR(20) NOT NULL
);

INSERT INTO store_transactions
    (transaction_id, store_id, region_id, sales_amount, transaction_status)
VALUES
    (1, 101, 1, 15000.00, 'COMPLETED'),
    (2, 102, 1, 9000.00,  'COMPLETED'),
    (3, 103, 1, 12000.00, 'COMPLETED'),
    (4, 201, 2, 18000.00, 'COMPLETED'),
    (5, 202, 2, 11000.00, 'COMPLETED'),
    (6, 203, 2, 7000.00,  'PENDING');


WITH regional_sales_baseline AS(
SELECT 
   region_id,
   AVG(sales_amount) AS avg_sales
FROM store_transactions 
WHERE transaction_status='COMPLETED'
GROUP BY region_id
)

SELECT
  s.store_id,
  s.region_id,
  s.sales_amount,
  b.avg_sales
FROM store_transactions AS s
INNER Join regional_sales_baseline AS b
ON s.region_id=b.region_id
WHERE s.transaction_status='COMPLETED'
  AND s.sales_amount>b.avg_sales;
  
--multi-CTE
WITH clean_staging_data AS (
    SELECT
        store_id,
        SUM(sales_amount) AS total_sales
    FROM store_transactions
    WHERE transaction_status = 'COMPLETED'
    GROUP BY store_id
),
ranked_stores AS (
    SELECT
        store_id,
        total_sales
    FROM clean_staging_data
    WHERE total_sales > 10000
)
SELECT *
FROM ranked_stores;


-- Active Learning Walkthrough & Sandbox
CREATE TABLE cte_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    created_at DATE NOT NULL
);

INSERT INTO cte_customers (customer_id, customer_name, created_at)
VALUES
    (1, 'Amina Khan', '2025-01-15'),
    (2, 'Rahul Mehta', '2025-03-10'),
    (3, 'Sara Ali', '2024-11-20'),
    (4, 'David Thomas', '2025-06-05');


CREATE TABLE cte_orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES cte_customers(customer_id),
    order_quantity INT NOT NULL,
    order_amount NUMERIC(10, 2) NOT NULL
);

INSERT INTO cte_orders (order_id, customer_id, order_quantity, order_amount)
VALUES
    (101, 1, 12, 2400.00),
    (102, 2, 5, 850.00),
    (103, 3, 15, 3100.00),
    (104, 4, 20, 4200.00),
    (105, 1, 8, 1600.00);


WITH high_quantity_orders AS(
  SELECT
  order_id,
  customer_id,
  order_quantity,
  order_amount
  FROM cte_orders
  WHERE order_quantity>10
)

SELECT
  h.order_id,
  c.customer_name,
  h.order_quantity,
  h.order_amount,
  c.created_at
  
FROM high_quantity_orders AS h
INNER join cte_customers AS c
 ON h.customer_id=c.customer_id
WHERE order_quantity>10 
  AND c.created_at> '2025-01-01'




















	