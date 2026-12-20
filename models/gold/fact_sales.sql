-- fct_sales : one row per sale, with the promotion that applied that day.
-- INCREMENTAL: the first run loads everything; later runs add only the new sales.
{{ config(materialized='incremental', unique_key='sale_id') }}

WITH sales AS (
    SELECT * FROM {{ ref('stg_sales') }}
    {% if is_incremental() %}
    -- only sales loaded after the newest one already in this table
    WHERE loaded_at > (SELECT COALESCE(MAX(loaded_at), '1900-01-01'::TIMESTAMP_LTZ) FROM {{ this }})
    {% endif %}
),
promotions AS (
    SELECT * FROM {{ ref('stg_promotions') }}
)
SELECT
    s.sale_id,
    s.sale_ts,
    s.sale_date,
    s.store_id,
    s.customer_id,
    s.product_id,
    s.channel,
    s.quantity,
    s.unit_price,
    s.gross_amount,
    p.promo_id,
    COALESCE(p.discount_pct, 0)                                    AS discount_pct,
    ROUND(s.gross_amount * (1 - COALESCE(p.discount_pct, 0) / 100), 2) AS net_amount,
    s.loaded_at
FROM sales s
LEFT JOIN promotions p
       ON p.product_id = s.product_id
      AND s.sale_date BETWEEN p.start_date AND p.end_date
QUALIFY ROW_NUMBER() OVER (PARTITION BY s.sale_id ORDER BY p.discount_pct DESC NULLS LAST) = 1 ;  -- best promotion only
