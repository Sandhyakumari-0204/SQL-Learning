INSERT INTO product_inventory VALUES
(8,  'Classic Denim Bomber Jacket', 'APPR-9022', 40.00, '2026-02-02'),
(9,  'Insulated Steel TUMBLER',     'HOME-2210', 14.50, '2026-02-18'),
(10, 'Waterproof rain jacket',      'APPR-3101', 55.00, '2026-03-10'),
(11, 'Glass Tumbler Set',           'HOME-5000',  9.99, '2026-03-12');

--LIKE

SELECT*FROM product_inventory
WHERE product_name LIKE '%Wireless%';

--ILIKE

SELECT*FROM product_inventory
WHERE product_name ILIKE '%jacket'
OR  product_name ILIKE'%tumbler';

--pattern matching with AND

SELECT*FROM product_inventory
WHERE product_sku LIKE 'HOME-____'
AND wholesale_cost<15.00;