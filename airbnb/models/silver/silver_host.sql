{{
  config(
    materialized = 'incremental',
    unique_key = 'host_id'
  )
}}

select
    host_id,
    replace(host_name, ' ', '_') as host_name,
    host_since,
    is_superhost as is_super_host,
    response_rate,
    case
        when response_rate > 95 then 'Very Good'
        when response_rate > 80 then 'Good'
        when response_rate > 60 then 'Fair'
        else 'Poor'
    end as response_rate_quality,
    created_at
from {{ ref('bronze_hosts') }}

{% if is_incremental() %}
  -- This filter ensures we only pull rows newer than the latest date in the current table
  where created_at > (select max(created_at) from {{ this }})
{% endif %}