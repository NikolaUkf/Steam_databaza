select
    u.user_id,
    count(f.review_id)                                  as review_count,
    count(distinct f.game_id)                           as games_reviewed,
    round(avg(f.is_recommended::int) * 100, 1)          as recommended_pct,
    round(sum(f.hours), 1)                              as total_hours,
    round(avg(f.hours), 1)                              as avg_hours,
    sum(f.helpful_votes)                                as total_helpful_votes,
    min(f.review_date)                                  as first_review_date,
    max(f.review_date)                                  as last_review_date
from {{ ref('fact_recommendations') }} f
inner join {{ ref('dim_user') }} u on u.user_id = f.user_id
group by u.user_id