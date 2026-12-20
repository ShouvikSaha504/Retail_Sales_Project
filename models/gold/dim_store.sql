-- dim_store : one row per store, with its region's manager and monthly target (from a seed).
SELECT
    s.store_id,
    s.store_name,
    s.city,
    s.region,
    s.opened_date,
    t.region_manager,
    t.monthly_target_inr
FROM {{ ref('stg_stores') }} s
LEFT JOIN {{ ref('region_target') }} t
    ON t.region = s.region
