SELECT
sale_id, 
gross_amount, 
discount_pct,
net_amount
FROM {{ref("fact_sales")}}
WHERE net_amount < 0
OR net_amount > gross_amount

-- assert_net_amount_valid: A singluar test case

-- It returns a row when, that are wrong DBT passes the test when no row returns

-- Rule: A discount can only lower the price, so net amount should be between 0 and gross amount