-- stg_sales : clean sales. Removes duplicate lines and sales with zero quantity.
WITH source AS (
    SELECT * FROM {{ source('bronze', 'sales_raw') }}
),
deduplicated AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY TRIM(sale_id) ORDER BY _loaded_at DESC) AS row_num
    FROM source
)
SELECT
    TRIM(sale_id)                         AS sale_id,
    TRY_TO_TIMESTAMP(sale_ts)             AS sale_ts,
    TO_DATE(TRY_TO_TIMESTAMP(sale_ts))    AS sale_date,
    TRIM(store_id)                        AS store_id,
    TRIM(customer_id)                     AS customer_id,
    TRIM(product_id)                      AS product_id,
    TRY_TO_NUMBER(quantity)               AS quantity,
    TRY_TO_NUMBER(unit_price, 12, 2)      AS unit_price,
    TRY_TO_NUMBER(quantity) * TRY_TO_NUMBER(unit_price, 12, 2) AS gross_amount,
    UPPER(TRIM(channel))                  AS channel,     -- store / STORE  ->  STORE
    {{ audit_columns() }}
FROM deduplicated
WHERE row_num = 1                                         -- one row per sale
  AND TRY_TO_NUMBER(quantity) > 0                         -- a sale must sell something
