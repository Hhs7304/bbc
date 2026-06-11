{{ config(materialized='table', unique_key='host_id') }}

SELECT 
    HOST_ID,
    REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME, -- Standardizes formatting
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,
    CASE 
        WHEN RESPONSE_RATE > 95 THEN 'VERY GOOD'
        WHEN RESPONSE_RATE BETWEEN 80 AND 95 THEN 'GOOD'
        WHEN RESPONSE_RATE BETWEEN 60 AND 80 THEN 'FAIR'
        ELSE 'POOR'
    END AS RESPONSE_RATE_QUALITY,
    CREATED_AT
FROM 
    {{ ref('bronze_hosts') }}