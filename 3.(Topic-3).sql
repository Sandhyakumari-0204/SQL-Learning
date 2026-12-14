CREATE TABLE Product_Inventory(
Product_id INT,
Product_name VARCHAR(150),
product_sku VARCHAR(30),
Wholesale_cost DECIMAL(10,2),
Date_stocked DATE
);

SELECT*FROM Product_inventory;

INSERT INTO Product_Inventory VALUES
(1,'HD MONITOR','TECH-1090',210.00,'2026-01-10'),
(2,'QUANTUM PRO WIRELESS','TECH-4401',24.50,'2026-01-15'),
(3, 'Wireless Headphones', 'TECH-2205', 89.99, '2026-02-10'),
(4, 'Ceramic Coffee Mug', 'HOME-1122', 8.75, '2026-01-20'),
(5, 'Cast Iron Skillet', 'HOME-3390', 62.00, '2025-11-05'),
(6, 'USB-C Charging Cable', 'TECH-7788', 12.99, '2026-05-18'),
(7, 'Wireless Keyboard', 'TECH-5563', 45.00, '2026-03-01');
