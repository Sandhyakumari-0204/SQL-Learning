SELECT*FROM lab_customer
SELECT *FROM lab_order
--The LEFT JOIN (Left Outer Join)

SELECT 
  c.customer_name,
  o.order_id
FROM lab_customer  AS c
LEFT JOIN lab_order  AS o 
ON c.customer_id=o.customer_id;

--The RIGHT JOIN (Right Outer Join)
SELECT 
  c.customer_name,
  o.order_id
FROM lab_customer c
RIGHT JOIN lab_order o 
ON c.customer_id=o.customer_id;