# Write your MySQL query statement below
-- 전체 트랜잭션의 갯수와 총금액, approved된 트랜잭션의 갯수와 총금액
-- grain: 월xt국가별 
-- 필터 조건 : 전체 , 승인된(state="approved")

select DATE_FORMAT(trans_date,'%Y-%m') as month,
country,
count(*) as trans_count,
count(case when state='approved' then 1 end) as approved_count,
sum(amount) as trans_total_amount,
sum(case when state='approved' then amount else 0 end) as approved_total_amount
from Transactions
group by DATE_FORMAT(trans_date,'%Y-%m'),country