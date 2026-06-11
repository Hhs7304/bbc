{{config(materialized= 'incremental', unique_key = 'booking_id')}}

    SELECT 
       booking_id,
       LISTING_ID,
       BOOKING_DATE,
         {{multiply('NIGHTS_BOOKED', 'BOOKING_AMOUNT', 3)}}+ CLEANING_FEE+SERVICE_FEE AS TOTAL_AMOUNT,
        BOOKING_STATUS,
        CREATED_AT
    FROM 
       {{ref('bronze_bookings')}}