SELECT 
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_pct
FROM {{ source('retail_staging', 'order_items') }}
WHERE quantity > 0 -- Filters out the negative quantities