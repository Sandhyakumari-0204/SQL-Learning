SELECT*FROM analytical_sale;
--1) Calculate Global Sales Metrics
SELECT
    SUM(total_revenue) AS total_sales,
	AVG(total_revenue) AS avg_sales,
	COUNT(*)AS total_trasaction,
	MAX(TOTAL_REVENUE) AS highest_transaction,
	MIN(total_revenue) AS lowest_transaction
FROM analytical_sale;

--2) Count Distinct Categories
SELECT 
    COUNT(DISTINCT product_category) 
	AS unique_categories
FROM analytical_sale;
--explaination
--COUNT(*) counts all records
--COUNT(DISTINCT product_category)  counts only unique categories

--3) Segment Revenue Using GROUP BY
SELECT 
    product_category,
	SUM(total_revenue) AS category_revenue,
	SUM(unit_sold) AS category_unit
FROM 
    analytical_sale
GROUP BY 
    product_category;

--4) Rank Categories by Revenue
SELECT 
    product_category,
    SUM (total_revenue)AS categories_revenue 
FROM 
    analytical_sale
GROUP BY 
    product_category
ORDER BY 
     categories_revenue DESC;

--5) Filter Individual Records Using WHERE

SELECT 
      transaction_id,
      product_category,
	  unit_sold,
	  total_revenue
FROM
      analytical_sale
WHERE 
      unit_sold>1;
--WHERE filters individual records and displays only rows where unit_sold is greater than 1

--6) Filter Aggregated Results Using HAVING
SELECT 
  product_category,
  SUM(total_revenue) AS category_revenue
FROM 
  analytical_sale
GROUP BY
  product_category
HAVING 
  SUM(total_revenue) >300
ORDER BY category_revenue DESC;

--7) Combine WHERE, GROUP BY, and HAVING
SELECT 
  product_category,
  SUM(total_revenue) AS category_revenue
FROM
  analytical_sale
WHERE 
  unit_sold>1
GROUP BY 
  product_category
HAVING
  SUM(total_revenue)>250;

--8) Apply SQL Logical Execution Order
SELECT 
  product_category,
  SUM(total_revenue) AS category_revenue
FROM
  analytical_sale
WHERE unit_sold>1
GROUP BY
  product_category
HAVING SUM(total_revenue)>250
ORDER BY category_revenue DESC
LIMIT 2;

--logical execution order:
--1.FROM-select the table
--2.WHER-filter individual rows
--3.GROUP BY-create groups
--4.HAVING-filter groups
--5.SELECT-calculate and display
--6.ORDER BY- sort result
--7.LIMIT-display only the top 2 rows

--9) Identify and Correct an Aggregation Error
SELECT
    product_category,
    transaction_id,
    SUM(total_revenue) AS category_revenue
FROM analytical_sale
GROUP BY product_category;

--why is it incorrect?
--Because transaction_id is neither included in the GROUP BY clause nor used inside an aggregate function

--correct query:
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sale
GROUP BY product_category;

--alternative query(group by columns)
SELECT
    product_category,
    transaction_id,
    SUM(total_revenue) AS category_revenue
FROM analytical_sale
GROUP BY product_category,transaction_id;


