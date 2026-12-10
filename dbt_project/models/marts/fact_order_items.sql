SELECT 
    oi.order_item_id AS order_item_sk,
    oi.order_id,
    o.customer_id AS customer_sk,
    oi.product_id AS product_sk,
    TO_CHAR(o.order_date, 'YYYYMMDD')::int AS date_sk,
    oi.quantity,
    oi.unit_price,
    oi.discount_pct,
    -- Calculate total amount for this specific line item
    (oi.quantity * oi.unit_price) * (1 - (oi.discount_pct / 100.0)) AS line_total_amount
FROM {{ ref('stg_order_items') }} oi
JOIN {{ ref('stg_orders') }} o 
    ON oi.order_id = o.order_id
WHERE o.order_status = 'COMPLETED' -- Only care about completed sales in our fact table