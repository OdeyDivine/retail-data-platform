SELECT 
    payment_id,
    order_id,
    payment_method,
    payment_status,
    amount
FROM {{ source('retail_staging', 'payments') }}