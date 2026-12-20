-- stg_products : clean products. Text becomes real numbers and true/false.
SELECT
    TRIM(product_id)                     AS product_id,
    {{ clean_text('product_name') }}     AS product_name,
    {{ clean_text('category') }}         AS category,
    TRY_TO_NUMBER(unit_price, 12, 2)     AS unit_price,
    (UPPER(TRIM(is_active)) = 'Y')       AS is_active,
    {{ audit_columns() }}
FROM {{ source('bronze', 'products_raw') }}