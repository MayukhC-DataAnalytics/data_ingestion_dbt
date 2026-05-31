{{ config(materialized="ephemeral") }}

with
    listings as (
        select distinct
            LISTING_ID,
            PROPERTY_TYPE,
            ROOM_TYPE,
            CITY,
            COUNTRY,
            ACCOMMODATES,
            BEDROOMS,
            BATHROOMS,
            PRICE_PER_NIGHT,
            PRICE_PER_NIGHT_TAG,
            LISTING_CREATED_AT
        from {{ ref("obt") }}
    )

select *
from listings
