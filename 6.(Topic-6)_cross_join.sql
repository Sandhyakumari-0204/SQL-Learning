
--cross join
SELECT 
  c.customer_name,
  o.order_id,
  o.total_order
FROM
  lab_customer AS c
CROSS JOIN
  lab_order AS o;