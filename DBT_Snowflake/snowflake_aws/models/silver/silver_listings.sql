{{ config(materialized='table', unique_key='listing_id') }}

SELECT 
    LISTING_ID,
    HOST_ID,
    TRIM(UPPER(PROPERTY_TYPE)) AS PROPERTY_TYPE, -- Standardizes text format
    TRIM(UPPER(ROOM_TYPE)) AS ROOM_TYPE,
    CITY,
    COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,
    CASE 
        WHEN PRICE_PER_NIGHT < 100 THEN 'LOW'
        WHEN PRICE_PER_NIGHT BETWEEN 100 AND 200 THEN 'MEDIUM'
        ELSE 'HIGH'
    END AS PRICE_PER_NIGHT_TAG, -- Logic to bucket listing values
    CREATED_AT
FROM 
    {{ ref('bronze_listings') }}