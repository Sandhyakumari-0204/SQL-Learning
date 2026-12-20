SELECT 
   product_category,
   SUM(total_revenue) AS category_revenue
FROM 
    analytical_sale
GROUP BY product_category
HAVING SUM(total_revenue) >500.00;

--Combining Both Filters in a Single Query
SELECT
  product_category,
  SUM(total_revenue) AS filtered_category_revenue
FROM
   analytical_sale
where
    unit_sold>1
GROUP BY
    product_category
having
    SUM(total_revenue)>1000.00;

SELECT*FROM analytical_sale

--Practice Lab 
SELECT
  product_category,
  SUM(total_revenue) AS category_gross,
  SUM(unit_sold) AS total_units
FROM analytical_sale
GROUP BY product_category;

--Filter Group Results Using HAVING
SELECT 
  product_category,
  SUM(total_revenue) AS high_value_gross
FROM
  analytical_sale
GROUP BY
  product_category
HAVING 
   SUM(total_revenue) >300.00;