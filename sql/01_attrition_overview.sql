-- ============================================================
-- Attrition overview by department and job role
-- ============================================================
-- Returns the headline numbers: how many employees, how many left,
-- attrition rate, and average tenure per department & job role.
-- Used in the executive summary section of the report.

select
    department,
    job_role,
    count(*) as headcount,
    sum(case when attrition = 'Yes' then 1 else 0 end) as departures,
    round(
        sum(case when attrition = 'Yes' then 1 else 0 end) * 100.0 / count(*),
        2
    ) as attrition_rate_pct,
    round(avg(years_at_company), 1) as avg_tenure_years,
    round(avg(monthly_income), 0) as avg_monthly_income
from hr
group by department, job_role
order by attrition_rate_pct desc;
