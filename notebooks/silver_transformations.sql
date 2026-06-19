
CREATE OR REPLACE TABLE enterprise_etl.silver_customer_orders AS

SELECT

    o.order_id,

    c.customer_id,

    CONCAT(c.first_name,' ',c.last_name) AS customer_name,

    c.gender,

    c.country,

    c.status,

    c.annual_income,

    o.product,

    o.quantity,

    o.price,

    --------------------------------------------------
    -- Revenue Calculations
    --------------------------------------------------

    (o.quantity * o.price) AS gross_amount,

    ROUND((o.quantity * o.price) * 0.18,2) AS tax_amount,

    ROUND((o.quantity * o.price) * 1.18,2) AS final_amount,

    --------------------------------------------------
    -- CASE Statement
    --------------------------------------------------

    CASE
        WHEN (o.quantity * o.price) > 1000
            THEN 'HIGH_VALUE'

        WHEN (o.quantity * o.price)
             BETWEEN 500 AND 1000
            THEN 'MEDIUM_VALUE'

        ELSE 'LOW_VALUE'
    END AS order_category,

    --------------------------------------------------
    -- Income Segmentation
    --------------------------------------------------

    CASE
        WHEN c.annual_income >= 100000
            THEN 'HIGH_INCOME'

        WHEN c.annual_income BETWEEN 50000 AND 99999
            THEN 'MID_INCOME'

        ELSE 'LOW_INCOME'
    END AS income_category,

    --------------------------------------------------
    -- Business Rules
    --------------------------------------------------

    CASE
        WHEN c.status='active'
             AND c.annual_income > 80000
             THEN 'PREMIUM_CUSTOMER'

        WHEN c.status='active'
             THEN 'REGULAR_CUSTOMER'

        ELSE 'BLOCKED_CUSTOMER'
    END AS customer_segment,

    --------------------------------------------------
    -- IF ELSE Logic
    --------------------------------------------------

    IF(
        c.country='India',
        'DOMESTIC',
        'INTERNATIONAL'
    ) AS market_type,

    --------------------------------------------------
    -- CONCAT Operations
    --------------------------------------------------

    CONCAT(c.country,'_',o.product) AS business_key,

    CONCAT(c.first_name,'_',c.customer_id)
        AS customer_reference,

    --------------------------------------------------
    -- Audit Column
    --------------------------------------------------

    current_timestamp() AS etl_load_time

FROM enterprise_etl.bronze_customers c

INNER JOIN enterprise_etl.bronze_orders o

ON c.customer_id = o.customer_id
;

-- Verify Silver Table

SELECT *
FROM enterprise_etl.silver_customer_orders;