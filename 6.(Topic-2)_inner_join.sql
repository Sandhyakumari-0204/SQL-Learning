
--Create the Master Customer Directory Table:
CREATE TABLE lab_customer(
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50)
);

--Create the Dependent Orders Transaction Table:
CREATE TABLE lab_order(
  order_id INT PRIMARY KEY,
  customer_id INT,
  total_order DECIMAL(6,2)
);


INSERT INTO lab_customer VALUES
(1,'Alice'),
(2,'Bob'),
(3,'charlie');

INSERT INTO lab_order VALUES
(101,1,99.50),
(102,1,24.00),
(103,4,150.00);

--inner join
SELECT 
  c.customer_id,
  c.customer_name,
  o.order_id,
  o.total_order
FROM lab_customer AS c
INNER JOIN lab_order AS O
ON c.customer_id=o.customer_id;
