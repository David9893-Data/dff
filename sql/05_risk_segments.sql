-- ============================================================
-- High-risk segments — composite scoring
-- ============================================================
-- Identifies the segments most exposed to attrition by combining
-- multiple signals (tenure, overtime, income bracket, job role).
-- Used to prioritize where the HR team should act first.

with employee_scores as (
    select
        employee_number,
        department,
        job_role,
        years_at_company,
        monthly_income,
        overtime,
        attrition,
        (
            case when years_at_company <= 1 then 3
                 when years_at_company <= 3 then 2
                 else 0 end
            + case when overtime = 'Yes' then 2 else 0 end
            + case when monthly_income < 3000 then 2
                   when monthly_income < 5000 then 1
                   else 0 end
            + case when job_role in ('Sales Representative', 'Laboratory Technician')
                   then 1 else 0 end
        ) as risk_score
    from hr
),

risk_buckets as (
    select
        case
            when risk_score >= 6 then 'CRITICAL'
            when risk_score >= 4 then 'HIGH'
            when risk_score >= 2 then 'MEDIUM'
            else 'LOW'
        end as risk_segment,
        attrition,
        monthly_income
    from employee_scores
)

select
    risk_segment,
    count(*) as employees,
    sum(case when attrition = 'Yes' then 1 else 0 end) as departures,
    round(
        sum(case when attrition = 'Yes' then 1 else 0 end) * 100.0 / count(*),
        2
    ) as observed_attrition_rate_pct,
    round(avg(monthly_income), 0) as avg_income
from risk_buckets
group by risk_segment
order by case risk_segment
    when 'CRITICAL' then 1
    when 'HIGH' then 2
    when 'MEDIUM' then 3
    when 'LOW' then 4
end;
