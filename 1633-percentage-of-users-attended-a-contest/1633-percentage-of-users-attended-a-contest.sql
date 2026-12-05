# Write your MySQL query statement below
-- 최종 결과 한 행: 각 콘테스트별 유저 중 등록된 유저의 비율
-- 정렬: percentage 내림차순 , contest_id 오름차순
-- 조인키 : user_id 
select contest_id, round(count(*)/ (select count(*) from Users)*100 ,2)as percentage
from Users u
inner join Register r
on r.user_id=u.user_id 
group by contest_id 
order by percentage desc,contest_id
