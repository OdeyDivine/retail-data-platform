SELECT 
    customer_id AS customer_sk, -- Surrogate Key
    customer_id,
    first_name || ' ' || last_name AS full_name,
    email,
    phone,
    signup_date,
    is_active
FROM {{ ref('stg_customers') }}