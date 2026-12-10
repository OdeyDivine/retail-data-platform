WITH MonthlyRevenue AS (
    SELECT 
        d.year,
        d.month,
        SUM(f.line_total_amount) AS total_revenue
    FROM analytics.fact_order_items f
    JOIN analytics.dim_dates d ON f.date_sk = d.date_sk
    GROUP BY d.year, d.month
)
SELECT 
    year,
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY year, month) AS previous_month_revenue,
    total_revenue - LAG(total_revenue) OVER (ORDER BY year, month) AS revenue_difference
FROM MonthlyRevenue
ORDER BY year, month;

WITH ProductRevenue AS (
    SELECT 
        p.category_name,
        p.product_name,
        SUM(f.line_total_amount) AS total_revenue,
        ROW_NUMBER() OVER (PARTITION BY p.category_name ORDER BY SUM(f.line_total_amount) DESC) AS rank
    FROM analytics.fact_order_items f
    JOIN analytics.dim_products p ON f.product_sk = p.product_sk
    GROUP BY p.category_name, p.product_name
)
SELECT * FROM ProductRevenue WHERE rank <= 5
ORDER BY category_name, rank;

WITH CustomerLTV AS (
    SELECT 
        c.customer_sk,
        c.full_name,
        SUM(f.line_total_amount) AS lifetime_value
    FROM analytics.fact_order_items f
    JOIN analytics.dim_customers c ON f.customer_sk = c.customer_sk
    GROUP BY c.customer_sk, c.full_name
)
SELECT 
    full_name,
    lifetime_value,
    CASE 
        WHEN lifetime_value > 1500000 THEN 'Gold'
        WHEN lifetime_value BETWEEN 500000 AND 1500000 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM CustomerLTV
ORDER BY lifetime_value DESC;

SELECT 
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN payment_status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_transactions,
    ROUND((SUM(CASE WHEN payment_status = 'SUCCESS' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2) AS success_rate_pct
FROM staging.stg_payments
GROUP BY payment_method;

WITH FirstPurchase AS (
    SELECT 
        customer_sk,
        MIN(full_date) AS first_purchase_date
    FROM analytics.fact_order_items f
    JOIN analytics.dim_dates d ON f.date_sk = d.date_sk
    GROUP BY customer_sk
),
MonthlyCustomers AS (
    SELECT 
        d.year,
        d.month,
        f.customer_sk,
        MIN(fp.first_purchase_date) AS first_purchase
    FROM analytics.fact_order_items f
    JOIN analytics.dim_dates d ON f.date_sk = d.date_sk
    JOIN FirstPurchase fp ON f.customer_sk = fp.customer_sk
    GROUP BY d.year, d.month, f.customer_sk
)
SELECT 
    year,
    month,
    SUM(CASE WHEN first_purchase = MAKE_DATE(year, month, 1) THEN 1 ELSE 0 END) AS new_customers,
    SUM(CASE WHEN first_purchase < MAKE_DATE(year, month, 1) THEN 1 ELSE 0 END) AS returning_customers
FROM MonthlyCustomers
GROUP BY year, month
ORDER BY year, month;