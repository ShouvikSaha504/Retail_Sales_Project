-- dim_customer : one row per customer, for reports.
SELECT customer_id, first_name, last_name, email, city, signup_date, loyalty_tier
FROM {{ ref('stg_customer') }};
