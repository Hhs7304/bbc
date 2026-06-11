{{ config(materialized='table', schema='gold') }}

SELECT
    booking_id,
    listing_id,
    host_id,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    response_rate,
    total_amount
FROM 
    {{ ref('obt_bookings') }}