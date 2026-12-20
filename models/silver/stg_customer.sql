-- stg_customers : clean customers. Removes the duplicates, tidies names, emails and tiers.
WITH source AS (
    SELECT * FROM {{ source('bronze', 'customers_raw') }}
),
deduplicated AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY TRIM(customer_id) ORDER BY _loaded_at DESC) AS row_num
    FROM source
)
SELECT
    TRIM(customer_id)                AS customer_id,
    {{ clean_text('first_name') }}   AS first_name,
    {{ clean_text('last_name') }}    AS last_name,
    LOWER(TRIM(email))               AS email,          -- one spelling for every email
    {{ clean_text('city') }}         AS city,
    TRY_TO_DATE(signup_date)         AS signup_date,
    INITCAP(TRIM(loyalty_tier))      AS loyalty_tier,   -- GOLD / gold / Gold  ->  Gold
    {{ audit_columns() }}
FROM deduplicated
WHERE row_num = 1                                       -- keep one row per customer
