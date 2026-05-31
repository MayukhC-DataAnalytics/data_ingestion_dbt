{% set congigs = [
    {
        "table": "PROD.SILVER.SILVER_BOOKINGS",
        "columns": "SILVER_bookings.*",
        "alias": "SILVER_bookings",
    },
    {
        "table": "PROD.SILVER.SILVER_LISTINGS",
        "columns": "SILVER_listings.HOST_ID, SILVER_listings.PROPERTY_TYPE, SILVER_listings.ROOM_TYPE, SILVER_listings.CITY, SILVER_listings.COUNTRY, SILVER_listings.ACCOMMODATES, SILVER_listings.BEDROOMS, SILVER_listings.BATHROOMS, SILVER_listings.PRICE_PER_NIGHT, silver_listings.PRICE_PER_NIGHT_TAG, silver_listings.listing_created_at",
        "alias": "SILVER_listings",
        "join_condition": "SILVER_bookings.listing_id = SILVER_listings.listing_id",
    },
    {
        "table": "PROD.SILVER.SILVER_HOST",
        "columns": "SILVER_host.HOST_NAME, SILVER_host.HOST_SINCE, SILVER_host.IS_SUPER_HOST, SILVER_host.RESPONSE_RATE, SILVER_host.RESPONSE_RATE_QUALITY, SILVER_host.CREATED_AT AS HOST_CREATED_AT",
        "alias": "SILVER_host",
        "join_condition": "SILVER_listings.host_id = SILVER_host.host_id",
    },
] %}


select
    {% for config in congigs %}
        {{ config["columns"] }}{% if not loop.last %},{% endif %}
    {% endfor %}
from
{% for config in congigs %}
        {% if loop.first %} {{ config["table"] }} as {{ config["alias"] }}
    {% else %}
        left join
            {{ config["table"] }} as {{ config["alias"] }}
            on {{ config["join_condition"] }}
    {% endif %}
{% endfor %}
