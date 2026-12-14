--UNION
SELECT product_name, product_id 
FROM product_inventory 
WHERE wholesale_cost > 100.00
UNION
SELECT product_name, product_id 
FROM product_inventory
WHERE date_stocked < '2026-03-01';

 --UNION ALL
SELECT product_name, product_id 
FROM product_inventory 
WHERE wholesale_cost > 100.00
UNION ALL
SELECT product_name, product_id 
FROM product_inventory
WHERE date_stocked < '2026-03-01';

--INTERSECT
SELECT product_name,product_id
FROM product_inventory
WHERE wholesale_cost>100.00
INTERSECT 
SELECT product_name,product_id
FROM product_inventory
WHERE date_stocked<'2026-03-01'

--EXCEPT
SELECT product_name,product_id
FROM product_inventory
WHERE wholesale_cost>100.00
EXCEPT
SELECT product_name,product_id
FROM product_inventory
WHERE date_stocked<'2026-03-01'

