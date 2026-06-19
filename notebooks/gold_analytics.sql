
CREATE OR REPLACE TABLE enterprise_etl.gold_sales_summary AS

SELECT

    country,

    customer_segment,

    order_category,

    COUNT(*) AS total_orders,

    SUM(gross_amount) AS total_sales,

    AVG(gross_amount) AS avg_sales,

    MAX(gross_amount) AS highest_sale,

    MIN(gross_amount) AS lowest_sale

FROM enterprise_etl.silver_customer_orders

GROUP BY

    country,
    customer_segment,
    order_category
;

--------------------------------------------------
-- Gold Customer Summary
--------------------------------------------------

CREATE OR REPLACE TABLE enterprise_etl.gold_customer_summary AS

SELECT

    customer_name,

    country,

    customer_segment,

    COUNT(order_id) AS total_orders,

    SUM(final_amount) AS lifetime_value,

    AVG(final_amount) AS avg_order_value

FROM enterprise_etl.silver_customer_orders

GROUP BY

    customer_name,
    country,
    customer_segment
;

--------------------------------------------------
-- Gold Product Summary
--------------------------------------------------

CREATE OR REPLACE TABLE enterprise_etl.gold_product_summary AS

SELECT

    product,

    COUNT(*) AS total_orders,

    SUM(quantity) AS total_quantity,

    SUM(final_amount) AS total_revenue,

    AVG(final_amount) AS avg_revenue

FROM enterprise_etl.silver_customer_orders

GROUP BY product
;

--------------------------------------------------
-- Gold Country Revenue
--------------------------------------------------

CREATE OR REPLACE TABLE enterprise_etl.gold_country_revenue AS

SELECT

    country,

    COUNT(*) AS total_transactions,

    SUM(final_amount) AS total_revenue,

    AVG(final_amount) AS avg_revenue,

    MAX(final_amount) AS highest_transaction

FROM enterprise_etl.silver_customer_orders

GROUP BY country
;

--------------------------------------------------
-- Gold Top Customers
--------------------------------------------------

CREATE OR REPLACE TABLE enterprise_etl.gold_top_customers AS

SELECT *

FROM
(
    SELECT

        customer_name,

        country,

        final_amount,

        ROW_NUMBER() OVER
        (
            PARTITION BY country
            ORDER BY final_amount DESC
        ) AS customer_rank

    FROM enterprise_etl.silver_customer_orders
)

WHERE customer_rank <= 3
;

--------------------------------------------------
-- Optimization
--------------------------------------------------

OPTIMIZE enterprise_etl.gold_sales_summary;

--------------------------------------------------
-- Verification Queries
--------------------------------------------------

SELECT * FROM enterprise_etl.gold_sales_summary;
SELECT * FROM enterprise_etl.gold_customer_summary;
SELECT * FROM enterprise_etl.gold_product_summary;
SELECT * FROM enterprise_etl.gold_country_revenue;
SELECT * FROM enterprise_etl.gold_top_customers;