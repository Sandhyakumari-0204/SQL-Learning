CREATE SCHEMA IF NOT EXISTS module9;
SET search_path TO module9;

CREATE TABLE orders (
    order_id        INT PRIMARY KEY,
    customer_id     INT,
    order_quantity  INT,
    order_amount    DECIMAL(8,2),
    promo_code      VARCHAR(20),
    order_timestamp TIMESTAMP
);

INSERT INTO orders VALUES
(1, 501, 8, 200.00, NULL,     '2026-01-05 09:15:00'),
(2, 502, 3, 100.00, 'SAVE10', '2026-01-18 14:40:00'),
(3, 503, 1,  30.00, NULL,     '2026-02-02 19:05:00'),
(4, 501, 2,  75.00, NULL,     '2026-02-14 11:30:00'),
(5, 504, 6, 320.00, 'SAVE10', '2026-03-09 08:45:00');


SELECT 
 order_id,
 customer_id,
 order_amount,
 CASE 
   WHEN order_amount >=150 THEN 'Premium Priority'
   WHEN order_amount >=50 AND order_amount<150 THEN 'Standard Shipping'
   ELSE 'Budget Processing'
 END AS Shipping_tier
FROM orders;   

--Active Learning Walkthrough & Sandbox Challenge

SELECT
  order_id,
  customer_id,
  order_quantity,
  CASE 
    WHEN order_quantity>5 THEN 'Bulk Purchase'
	WHEN order_quantity BETWEEN 2 AND 5 THEN 'Standard Purchase'
	ELSE 'Single Item'
  END AS "purchase_type"
FROM orders;
