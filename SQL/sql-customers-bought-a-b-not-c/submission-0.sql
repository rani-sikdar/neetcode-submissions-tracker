-- Write your query below
select c.customer_id, c.customer_name
from customers c inner join orders o
on c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(CASE WHEN o.PRODUCT_NAME = 'A' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN o.PRODUCT_NAME = 'B' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN o.PRODUCT_NAME = 'C' THEN 1 ELSE 0 END) = 0
ORDER BY c.customer_name;