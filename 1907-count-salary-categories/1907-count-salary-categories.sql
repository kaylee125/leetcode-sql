WITH categories AS (
    SELECT 'Low Salary' AS category
    UNION ALL SELECT 'Average Salary'
    UNION ALL SELECT 'High Salary'
),
 data as (
    select case when income <20000 then 'Low Salary' 
    when income between 20000 and 50000 then 'Average Salary'
    when income>50000 then 'High Salary' end  as category,
    account_id,
    income
    from Accounts 
)
select c.category,
count(account_id) as accounts_count
from categories c
left join data d 
on c.category=d.category
group by c.category
