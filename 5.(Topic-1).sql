CREATE TABLE analytical_sale(
  transaction_id INT PRIMARY KEY,
  product_category VARCHAR(100),
  unit_sold INT,
  total_revenue DECIMAL(8,0)
);

INSERT INTO analytical_sale VALUES
(1, 'Electronics', 2, 1199.98),
(2, 'Apparel', 5, 125.00),
(3, 'Electronics', 1, 45.00),
(4, 'Home Goods', 3, 270.00),
(5, 'Apparel', 1, 45.00),
(6, 'Electronics', 4, 2400.00);

SELECT SUM(total_revenUe) AS gross_revenue,
       AVG(total_revenue) AS average_order_value,
	   count(*) AS total_tractions
FROM
     analytical_sale; 