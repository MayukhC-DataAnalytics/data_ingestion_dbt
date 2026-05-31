{{ config(materialized="ephemeral") }}

with
    hosts as (
        select distinct
            HOST_ID,
            HOST_NAME,
            HOST_SINCE,
            IS_SUPER_HOST,
            RESPONSE_RATE,
            RESPONSE_RATE_QUALITY,
            HOST_CREATED_AT
        from {{ ref("obt") }}
    )

select *
from hosts
