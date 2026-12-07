select
    g.price_category,
    count(distinct g.game_id)                           as game_count,
    count(f.review_id)                                  as review_count,
    round(avg(f.is_recommended::int) * 100, 1)          as recommended_pct,
    round(avg(f.hours), 1)                              as avg_hours
from {{ ref('fact_recommendations') }} f
inner join {{ ref('dim_game') }} g on g.game_id = f.game_id
group by g.price_category