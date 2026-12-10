SELECT 
    order_id,
    customer_id,
    shipping_address_id,
    CAST(order_date AS DATE) AS order_date,
    UPPER(TRIM(status)) AS order_status, -- Fixes "completed", "Complet...", etc.
    total_amount
FROM {{ source('retail_staging', 'orders') }}