SELECT 
    product_id AS product_sk, -- Surrogate Key
    product_id,
    product_name,
    category_name,
    unit_price,
    cost_price
FROM {{ ref('stg_products') }}