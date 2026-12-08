# Write your MySQL query statement below
-- grain: customer 
-- 모든 등록된 제품을 구매한 customer 
select customer_id
from Customer 
group by customer_id
having count(distinct product_key) 
    =(select count(*) from Product)
