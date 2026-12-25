{{ config(
    materialized = 'incremental',
    uque_key = 'LISTING_ID', 
)}}
SELECT
    LISTING_ID,
    HOST_ID,
    PROPERTY_TYPE,
    ROOM_TYPE,
    CITY,
    COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,
    {{ tag('CAST(price_per_night AS INT)') }} as price_per_night_tag,
    CREATED_AT

FROM
    {{ ref('bronze_listings')}}
    