
select distinct
    (is_windows::int * 8 + is_mac::int * 4 + is_linux::int * 2 + is_steam_deck::int) as platform_id,
    is_windows    as windows,
    is_mac        as mac,
    is_linux      as linux,
    is_steam_deck as steam_deck
from {{ ref('stg_games') }}
