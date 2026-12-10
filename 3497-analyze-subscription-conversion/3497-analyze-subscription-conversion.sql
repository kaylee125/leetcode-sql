# Write your MySQL query statement below
-- 유저 행동 패턴 분석
-- grain: 무료 ->유료 전환한 유저
-- 전환 안한 유저를 어떻게 필터링하지? -> paid가 한번도 없는 유저는 전환 안함
-- 무료 체험 기간 동안 하루 평균 활동시간
-- 각 사용자의 유료 구독 기간 동안 하루 평균 활동 시간
-- 모두 소수 둘째자리 반올림
-- 무료 기간 없이 바로 유료로 시작한 유저도 고려

with data as (select user_id,
round(avg(case when activity_type='free_trial' then activity_duration end),2) as trial_avg_duration,
round(avg(case when activity_type='paid' then activity_duration end),2) as paid_avg_duration
from  UserActivity
where user_id in (select user_id -- 전환하지 않은 유저  제외
                from UserActivity
                where activity_type='paid'
                group by user_id)
group by user_id)
select * 
from data
where trial_avg_duration is not null

