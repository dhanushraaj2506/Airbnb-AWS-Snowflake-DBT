{%  set config = [
    {
        "table": "AIRBNB.GOLD.OBT",
        "columns": "GOLD_obt.BOOKING_ID, GOLD_obt.LISTING_ID, GOLD_obt.HOST_ID, GOLD_obt.TOTAL_AMOUNT, GOLD_obt.SERVICE_FEE, GOLD_obt.CLEANING_FEE, GOLD_obt.ACCOMMODATES, GOLD_obt.BEDROOMS, GOLD_obt.BATHROOMS, GOLD_obt.PRICE_PER_NIGHT, GOLD_obt.RESPONSE_RATE ",
        "alias": "GOLD_obt"
    },
    {
        "table": "AIRBNB.GOLD.DIM_LISTINGS",
        "columns": "",
        "alias": "DIM_listings",
        "join_condition": "GOLD_obt.listing_id = dim_listings.listing_id"
    },
    {
        "table": "AIRBNB.GOLD.DIM_HOSTS",
        "columns": "",
        "alias": "DIM_hosts",
        "join_condition": "GOLD_obt.host_id = dim_hosts.host_id"
    }
]%}
 
SELECT
        {{ config[0]['columns'] }}
            
FROM
    {% for conf in config %}    
        {% if loop.first %}
            {{ conf['table'] }} as {{ conf['alias'] }}
        {% else %}
            LEFT JOIN {{ conf['table'] }} as {{ conf['alias'] }}
            on {{ conf['join_condition']}}
        {% endif %}
    {% endfor %}
