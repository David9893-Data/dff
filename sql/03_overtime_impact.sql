-- ============================================================
-- Overtime impact on attrition
-- ============================================================
-- Cross-segments overtime with job role to find where overtime
-- amplifies attrition the most. Helps target which teams need
-- workload reviews first.

select
    job_role,
    overtime,
    count(*) as employees,
    sum(case when attrition = 'Yes' then 1 else 0 end) as departures,
    round(
        sum(case when attrition = 'Yes' then 1 else 0 end) * 100.0 / count(*),
        2
    ) as attrition_rate_pct
from hr
group by job_role, overtime
having count(*) >= 30
order by job_role, overtime desc;
