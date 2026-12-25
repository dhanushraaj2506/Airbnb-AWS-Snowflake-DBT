{%  set config = [
    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns": "silver_bookings.*",
        "alias": "SILVER_BOOKINGS"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_LISTINGS",
        "columns": "silver_listings.PROPERTY_TYPE, silver_listings.ROOM_TYPE, silver_listings.CITY, silver_listings.COUNTRY, silver_listings.ACCOMMODATES, silver_listings.BEDROOMS, silver_listings.BATHROOMS, silver_listings.PRICE_PER_NIGHT, silver_listings.PRICE_PER_NIGHT_TAG, silver_listings.CREATED_AT AS LISTING_CREATED_AT",
        "alias": "SILVER_LISTINGS",
        "join_condition": "silver_bookings.listing_id = silver_listings.listing_id"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_HOSTS",
        "columns": "silver_hosts.HOST_ID, silver_hosts.HOST_NAME, silver_hosts.HOST_SINCE, silver_hosts.IS_SUPERHOST, silver_hosts.RESPONSE_RATE, silver_hosts.RESPONSE_RATE_QUALITY, silver_hosts.CREATED_AT as HOST_CREATED_AT",
        "alias": "SILVER_HOSTS",
        "join_condition": "silver_listings.host_id = silver_hosts.host_id"
    }
]%}

SELECT
    {% for conf in config %}
        {{ conf['columns'] }}
            {% if not loop.last %} , 
            {% endif %}
    {% endfor %}

FROM
    {% for conf in config %}    
        {% if loop.first %}
            {{ conf['table'] }} as {{ conf['alias'] }}
        {% else %}
            LEFT JOIN {{ conf['table'] }} as {{ conf['alias'] }}
            on {{ conf['join_condition']}}
        {% endif %}
    {% endfor %}
