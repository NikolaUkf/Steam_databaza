select
    date_trunc('month', review_date)::date              as review_month,
    count(*)                                            as review_count,
    round(avg(is_recommended::int) * 100, 1)            as recommended_pct,
    round(avg(hours), 1)                                as avg_hours
from {{ ref('fact_recommendations') }}
group by 1