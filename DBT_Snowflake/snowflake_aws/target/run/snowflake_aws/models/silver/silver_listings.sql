
  
    

create or replace transient table AIRBNB.silver.silver_listings
    
    
    
    as (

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
    CREATED_AT
FROM 
    AIRBNB.bronze.bronze_listings
    )
;


  