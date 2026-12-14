--LIMIT 
SELECT*FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 1;

--OFFSET
SELECT*FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 10 OFFSET 5;