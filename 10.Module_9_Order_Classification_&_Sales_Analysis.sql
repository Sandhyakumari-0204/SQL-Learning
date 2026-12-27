--Task 1: Prepare Your Dataset
SET search_path TO module9;

SELECT*FROM orders;

--Task 2: Classify Orders Using CASE WHEN

SELECT order_id,
       customer_id,
	   order_amount,
	   CASE 
	     WHEN order_amount>150 THEN 'Premium Priority'
	     WHEN order_amount >= 50 AND order_amount<150 THEN 'Standard Shipping'
		 ELSE 'Budget Processing'
	   END AS shipping_tier
FROM orders;	

--Task 3: Classify Purchase Quantity Using CASE WHEN
SELECT
  order_id,
  order_quantity,
  CASE 
  WHEN order_quantity>5 THEN 'Bulh Purchase'
  WHEN order_quantity BETWEEN 2 AND 5 THEN 'standard Purchase'
  ELSE 'Single Item'
  END as purchase_type
FROM orders;

--Task 4: Handle Missing Values Using COALESCE
SELECT 
  order_id,
  promo_code,
  COALESCE (promo_code,'NO_PROMO') AS cleaned_promo_code
FROM orders;

--Task 5: Extract Date and Time Components
SELECT 
  order_id,
  order_timestamp,
  EXTRACT(Year FROM order_timestamp) AS order_year,
  EXTRACT(Month FROM order_timestamp) AS order_Month,
  EXTRACT(Hour FROM order_timestamp) AS  order_Hour
FROM orders;


--Task 6: Calculate Monthly Revenue
SELECT
   EXTRACT(Month FROM order_timestamp) AS isolated_month,
   SUM (order_amount) AS monthly_gross_revenue
FROM orders
GROUP BY EXTRACT(Month FROM order_timestamp)
ORDER BY isolated_month ASC;

--Task 7: Perform Date Calculations Using INTERVAL

SELECT 
 order_id,
 order_timestamp,
 order_timestamp + INTERVAL '7days' AS expected_delivery
FROM orders;
 
 
