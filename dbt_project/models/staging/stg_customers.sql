SELECT 
    customer_id,
    first_name,
    last_name,
    LOWER(TRIM(email)) AS email, -- Cleans the duplicate emails
    phone,
    signup_date,
    is_active
FROM {{ source('retail_staging', 'customers') }}