-- ============================================================
-- Compensation gap analysis
-- ============================================================
-- Compares average monthly income between employees who stayed
-- and employees who left, broken down by job level. Quantifies
-- the salary penalty associated with attrition.

select
    job_level,
    sum(case when attrition = 'No' then 1 else 0 end) as stayed,
    sum(case when attrition = 'Yes' then 1 else 0 end) as left_count,
    round(avg(case when attrition = 'No' then monthly_income end), 0) as avg_income_stayed,
    round(avg(case when attrition = 'Yes' then monthly_income end), 0) as avg_income_left,
    round(
        avg(case when attrition = 'No' then monthly_income end)
        - avg(case when attrition = 'Yes' then monthly_income end),
        0
    ) as income_gap
from hr
group by job_level
order by job_level;
