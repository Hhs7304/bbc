
  
    

create or replace transient table AIRBNB.silver.silver_hosts
    
    
    
    as (

SELECT 
    HOST_ID,
    HOST_NAME,
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,
    CREATED_AT
FROM 
    AIRBNB.bronze.bronze_hosts
    )
;


  