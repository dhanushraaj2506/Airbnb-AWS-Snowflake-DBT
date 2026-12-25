{{  
    config(
        severity = 'error'
    )
}}

SELECT
    1
FROM
    {{source('staging_schema', 'bookings')}}
    where BOOKING_AMOUNT < 200