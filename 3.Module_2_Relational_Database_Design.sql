SELECT current_DATABASE();

CREATE TABLE stores(
  store_id INT PRIMARY KEY,
  store_name VARCHAR(100) NOT NULL,
  city VARCHAR(50) NOT NULL,
  store_code VARCHAR(20) UNIQUE
);

INSERT INTO stores VALUES
(1,'Central Retail','Hyderabad','STR-001'),
(2,'Metro Retail','Bengaluru','STR-002'),
(3,'Urban Retail','Mumbai','STR-003'),
(4,'City Retail','Chennai','STR-004');

CREATE TABLE sales_transactions(
 trasaction_id INT PRIMARY KEY,
 store_id INT  NOT NULL,
 product_name VARCHAR(100) NOT NULL,
 quantity INT NOT NULL,
 sale_amount DECIMAL(10,2),
 sale_date DATE NOT NULL,
 FOREIGN KEY (store_id)
 REFERENCES stores(store_id)
);

INSERT INTO sales_transactions VALUES
(101, 1, 'Wireless Mouse', 2, 1500.00, '2026-01-05'),
(102, 1, 'Keyboard', 3, 3600.00, '2026-01-06'),
(103, 2, 'Monitor', 1, 12000.00, '2026-01-07'),
(104, 3, 'Headphones', 2, 4000.00, '2026-01-08'),
(105, 4, 'USB Cable', 5, 1250.00, '2026-01-09'),
(106, 2, 'Laptop Stand', 2, 3000.00, '2026-01-10');

SELECT * FROM stores;
SELECT*FROM sales_transactions;

--A.Primary key Constraint
--Reason:Duplicate stor_id is not allowed.

INSERT INTO stores VALUES
(1,'New Retail','Delhi','STR-005');

--B.Unique Constraint
--Duplicate store_code is not allowed

INSERT INTO stores VALUES
(5,'New Retail','Delhi','STR-001');

--C.NOT NULL Constraint
--Reason:PostgreSQL rejected the record because 
--store_name is NULL NOT does not allow null value

INSERT INTO stores VALUES
(5,NULL,'Delhi','STR-005');

--D.Foreign Key Constraint
--Reason:PostgreSQLrejected the record because
--store_id=99 does not exist in the stores table.

INSERT INTO sales_transactions VALUES
(107,99,'Tablet',1,1500.00,'2026-01-11'); 

