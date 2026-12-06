# Write your MySQL query statement below
-- grain: user_id 
-- Filter condition:action='confirmed'
-- 요구조건: 한번도 요청한적 없는 유저의 confirmation rate는 0 , 소숫점 둘째자리 반올림

select s.user_id ,
round(count(case when c.action='confirmed' then 1 end)/count(*),2) as confirmation_rate
from Signups s 
left join Confirmations c 
on s.user_id =c.user_id
group by s.user_id
