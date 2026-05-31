{{ config(materialized="incremental", unique_keys="listing_id") }}

select
    listing_id,
    host_id,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    created_at as listing_created_at,
    {{ tag("price_per_night") }} as price_per_night_tag
from {{ ref("bronze_listings") }}
