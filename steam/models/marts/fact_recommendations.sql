{{
    config(
        materialized='incremental',
        incremental_strategy='microbatch',
        unique_key='review_id',
        event_time='review_date',
        batch_size='month',
        begin='2022-01-01'
    )
}}

with recommendations as (
    select * from {{ ref('stg_recommendations') }}
),

games as (
    select * from {{ ref('stg_games').render() }}
)

select
    r.review_id,
    r.app_id as game_id,
    r.user_id,
    r.review_date,
    to_char(r.review_date, 'YYYYMMDD')::integer as date_id,
    (g.is_windows::int * 8 + g.is_mac::int * 4 + g.is_linux::int * 2 + g.is_steam_deck::int) as platform_id,
    r.is_recommended,
    r.hours,
    r.helpful_votes,
    r.funny_votes
from recommendations r
inner join games g on g.app_id = r.app_id