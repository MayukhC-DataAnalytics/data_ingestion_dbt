{% set bookings = 1 %}

select *
from {{ ref('bronze_bookings') }}
where nights_booked > {{bookings}}