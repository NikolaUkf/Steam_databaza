-- Active: 1790189759050@@127.0.0.1@5432@steam
{{
    config(
        materialized='incremental',
        incremental_strategy='microbatch',
        event_time='release_date',
        batch_size='year',
        begin='2010-01-01',
        lookback=1
    )
}}
select
    app_id as game_id,
    title,
    release_date,
    rating,
    positive_ratio,
    total_user_reviews,
    price_final,
    price_original,
    discount,
    case
        when price_final is null then 'Neznama'
        when price_final = 0 then 'Zadarmo'
        when price_final < 10 then 'Lacna (do 10 $)'
        when price_final < 30 then 'Stredna (10-30 $)'
        else 'Draha (od 30 $)'
    end as price_category
from {{ ref('stg_games') }}
