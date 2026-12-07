{{ config(materialized='table') }}

select
    f.*,
    row_number() over (
        partition by user_id order by review_date, review_id
    ) as user_review_number,
    round(avg(is_recommended::int) over (
        partition by game_id order by review_date, review_id
    ), 4) as running_recommend_ratio
from {{ ref('fact_recommendations') }} f