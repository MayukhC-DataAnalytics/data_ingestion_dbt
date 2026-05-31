{{
  config(
    materialized = 'incremental'
    )
}}

select * from {{ source('staging', 'bookings') }}

{% if is_incremental() %}
    -- Replace the variable with the actual column name
    where CREATED_AT > (select coalesce(max(CREATED_AT), '1900-01-01') from {{ this }})
{% endif %}