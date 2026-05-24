-- ============================================================
-- Attrition by tenure bucket
-- ============================================================
-- Tenure is one of the strongest signals of attrition risk.
-- This query segments employees by their tenure and computes
-- the attrition rate per bucket to highlight when the risk peaks.

with tenure_buckets as (
    select
        case
            when years_at_company <= 1 then '0-1 year (onboarding)'
            when years_at_company <= 3 then '1-3 years (early career)'
            when years_at_company <= 5 then '3-5 years (established)'
            when years_at_company <= 10 then '5-10 years (loyal)'
            else '10+ years (senior)'
        end as tenure_bucket,
        attrition,
        monthly_income
    from hr
)

select
    tenure_bucket,
    count(*) as employees,
    sum(case when attrition = 'Yes' then 1 else 0 end) as departures,
    round(
        sum(case when attrition = 'Yes' then 1 else 0 end) * 100.0 / count(*),
        2
    ) as attrition_rate_pct,
    round(avg(monthly_income), 0) as avg_income
from tenure_buckets
group by tenure_bucket
order by case tenure_bucket
    when '0-1 year (onboarding)' then 1
    when '1-3 years (early career)' then 2
    when '3-5 years (established)' then 3
    when '5-10 years (loyal)' then 4
    else 5
end;
