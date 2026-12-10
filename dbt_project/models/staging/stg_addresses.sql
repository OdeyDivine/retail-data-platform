SELECT 
    address_id,
    customer_id,
    address_type,
    city,
    state,
    country
FROM {{ source('retail_staging', 'addresses') }}