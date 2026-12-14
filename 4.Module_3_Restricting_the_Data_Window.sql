--Top 3 Highest-cost Item
SELECT * FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 3;

--Extract 4th & 5th Highest-Cost Item
SELECT * FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 2 OFFSET 3;