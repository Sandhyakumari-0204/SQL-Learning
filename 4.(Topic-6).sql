--single colummn
SELECT 
   product_name,
   wholesale_cost
FROM
   product_inventory
ORDER BY
   wholesale_cost DESC;

 --multiple columns
SELECT * FROM product_inventory
ORDER BY date_stocked DESC,product_name ASC;