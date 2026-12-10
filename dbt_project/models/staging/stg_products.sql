SELECT 
    p.product_id,
    p.category_id,
    c.category_name,
    p.product_name,
    p.unit_price,
    p.cost_price
FROM {{ source('retail_staging', 'products') }} p
LEFT JOIN {{ source('retail_staging', 'categories') }} c 
    ON p.category_id = c.category_id