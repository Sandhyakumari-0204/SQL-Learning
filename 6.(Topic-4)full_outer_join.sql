--full outer join
SELECT
 c.customer_name,
 o.order_id
FROM lab_customer AS c
FULL OUTER JOIN lab_order AS o
ON c.customer_id=o.customer_id;


