{{ config(materialized='ephemeral') }}
SELECT listing_id, property_type, room_type, city, country, price_per_night_tag, listing_created_at FROM {{ ref('obt_bookings') }}