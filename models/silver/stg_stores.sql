-- stg_stores : clean stores.
SELECT
    TRIM(store_id)                   AS store_id,
    {{ clean_text('store_name') }}   AS store_name,
    {{ clean_text('city') }}         AS city,
    {{ clean_text('region') }}       AS region,
    TRY_TO_DATE(opened_date)         AS opened_date,
    {{ audit_columns() }}
FROM {{ source('bronze', 'stores_raw') }}
