-- dim_store : one row per store.
SELECT store_id, store_name, city, region, opened_date
FROM {{ ref('stg_stores') }}
