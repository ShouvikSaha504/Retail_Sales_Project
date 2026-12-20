-- dim_date : one row per day, 2026 and 2027. Built from nothing with GENERATOR.
WITH days AS (
    SELECT DATEADD('day', SEQ4(), '2026-01-01'::DATE) AS date_day
    FROM TABLE(GENERATOR(ROWCOUNT => 730))
)
SELECT
    date_day,
    YEAR(date_day)                    AS year,
    MONTH(date_day)                   AS month,
    MONTHNAME(date_day)               AS month_name,
    DAYNAME(date_day)                 AS day_name,
    DAYOFWEEKISO(date_day) IN (6, 7)  AS is_weekend
FROM days;