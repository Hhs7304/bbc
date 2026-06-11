
  
    

create or replace transient table AIRBNB.dbt_schema.demo
    
    
    
    as (SELECT * FROM AIRBNB.STAGEING.LISTINGS
    )
;


  