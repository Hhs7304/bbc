
  
    

create or replace transient table AIRBNB.silver.silver_bookings
    
    
    
    as (

    SELECT 
       booking_id,
       LISTING_ID,
       BOOKING_DATE,
         
    ROUND(NIGHTS_BOOKED * BOOKING_AMOUNT, 3)
+ CLEANING_FEE+SERVICE_FEE AS TOTAL_AMOUNT,
        BOOKING_STATUS,
        CREATED_AT
    FROM 
       AIRBNB.bronze.bronze_bookings
    )
;


  