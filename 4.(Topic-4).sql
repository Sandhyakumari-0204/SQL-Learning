--Run a Price Threshold Filter
SELECT
    product_name,
	wholesale_cost
FROM product_inventory
WHERE 
    wholesale_cost>=50.00;

--Run a Comprehensive Range Search
SELECT *FROM product_inventory
WHERE date_stocked BETWEEN '2026-01-01' AND '2026-03-31';

--Apply the AND Operator
SELECT*FROM product_inventory
WHERE (wholesale_cost>=50.00 AND date_stocked='2026-01-01');

--Apply the OR Operator
SELECT * FROM product_inventory
WHERE(wholesale_cost<20.00 OR wholesale_cost>100.00 );

--Apply the NOT Operator
SELECT * FROM product_inventory
WHERE  NOT (wholesale_cosT BETWEEN 20.00 AND 100.00);

/*Sandbox Challenge
Write a query to retrieve products that meet both of the following requirements:

 ->The wholesale cost is less than $30 or greater than $80.
 ->The product was stocked between January 1 and March 31, 2026, inclusive.
Use AND, OR and parentheses to combine the conditions correctly. */

SELECT*FROM product_inventory
WHERE(wholesale_cost <30.00 OR wholesale_cost>80.00)
AND date_stocked BETWEEN '2026-01-01' AND '2026-03-31';

/*I verified the output of all queries. The AND operator
returns rows where both conditions are TRUE, 
while the OR operator returns rows where at least one condition is TRUE. 
I checked that all returned products match the given conditions.*/