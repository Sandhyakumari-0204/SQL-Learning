SELECT 
   product_category,
   SUM(total_revenue) AS category_revenue
FROM 
   analytical_sale
GROUP BY 
    product_category;

-- INVALID POSTGRESQL SYNTAX: This query will fail!
SELECT product_category,transaction_id,SUM(total_revenue)
FROM analytical_sale
GROUP BY product_category;

