
with bounds as (
    select min(review_date) as min_date, max(review_date) as max_date
    from {{ ref('stg_recommendations') }}
),

days as (
    select generate_series(min_date, max_date, interval '1 day')::date as full_date
    from bounds
)

select
    to_char(full_date, 'YYYYMMDD')::integer     as date_id,
    full_date,
    extract(day from full_date)::integer        as day,
    extract(month from full_date)::integer      as month,
    extract(quarter from full_date)::integer    as quarter,
    extract(year from full_date)::integer       as year,
    extract(isodow from full_date)::integer     as day_of_week,
    (array['Pondelok','Utorok','Streda','Stvrtok','Piatok','Sobota','Nedela'])
        [extract(isodow from full_date)::integer] as day_name,
    extract(isodow from full_date) in (6, 7)    as is_weekend
from days
