
select
    user_id,
    products_owned,
    reviews_written,
    case
        when reviews_written >= 20 then 'Vysoka'
        when reviews_written >= 5 then 'Stredna'
        else 'Nizka'
    end as activity_level
from {{ ref('stg_users') }}
