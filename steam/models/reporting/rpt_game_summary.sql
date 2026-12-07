select
    g.game_id,
    g.title,
    g.price_category,
    g.rating,
    count(f.review_id)                                  as review_count,
    sum(f.is_recommended::int)                          as recommended_count,
    round(avg(f.is_recommended::int) * 100, 1)          as recommended_pct,
    round(avg(f.hours), 1)                              as avg_hours,
    sum(f.helpful_votes)                                as total_helpful_votes
from {{ ref('fact_recommendations') }} f
inner join {{ ref('dim_game') }} g on g.game_id = f.game_id
group by g.game_id, g.title, g.price_category, g.rating