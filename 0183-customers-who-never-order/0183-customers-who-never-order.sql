# Write your MySQL query statement below
-- 한번도 주문한적 없는 고객의 Name 
-- 주문한적 없는 -> Order id 가 없는 
select c.name as Customers
from Customers c
left join Orders o 
on c.id=o.customerId
where o.id is null