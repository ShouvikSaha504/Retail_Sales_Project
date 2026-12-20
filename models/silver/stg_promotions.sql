-- stg_promotions : clean the promotions that came from Fabric OneLake.
SELECT
    TRIM(promo_id)                     AS promo_id,
    {{ clean_text('promo_name') }}     AS promo_name,
    TRIM(product_id)                   AS product_id,
    TRY_TO_NUMBER(discount_pct)        AS discount_pct,
    TRY_TO_DATE(start_date)            AS start_date,
    TRY_TO_DATE(end_date)              AS end_date,
    {{ audit_columns() }}
FROM {{ source('bronze', 'promotions_raw') }}
