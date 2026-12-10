WITH date_spine AS (
    SELECT 
        CAST(generate_series(
            '2024-01-01'::date, 
            '2026-12-31'::date, 
            '1 day'::interval
        ) AS date) AS date_day
)
SELECT
    TO_CHAR(date_day, 'YYYYMMDD')::int AS date_sk, -- Surrogate Key
    date_day AS full_date,
    EXTRACT(YEAR FROM date_day) AS year,
    EXTRACT(MONTH FROM date_day) AS month,
    TO_CHAR(date_day, 'Month') AS month_name,
    EXTRACT(DAY FROM date_day) AS day_of_month,
    TO_CHAR(date_day, 'Day') AS day_of_week
FROM date_spine