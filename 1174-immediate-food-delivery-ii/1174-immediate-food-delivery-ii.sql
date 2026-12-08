# Write your MySQL query statement below
-- grain: 유저별 첫번째 주문건에 대해 immediate의 비율
-- 유저별 첫번째 주문 그룹 만들기 -> 그중 order_date=customer_pref_delivery_date 한 항목을 'immediate' 그 외는 'scheduled'
-- 그룹에서 (immediate/전체)*100

with first_order as (
    select customer_id,min(order_date) as first_order_date
    from Delivery
    group by customer_id)
select 
(count(case when f.first_order_date = d.customer_pref_delivery_date then 1 else null end)/count(*))*100 as immediate_percentage
from first_order f
inner join Delivery d 
on f.first_order_date=order_date and f.customer_id=d.customer_id
