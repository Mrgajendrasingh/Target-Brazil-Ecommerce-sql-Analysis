-- 1. Data type of all columns in the "customers" table.


SELECT
column_name,
data_type
FROM
`dataset.INFORMATION_SCHEMA.COLUMNS`
WHERE
table_name = 'customers';

-- Insight
-- The customers table contains 5 well-structured columns with appropriate data types (STRING and INT64),
--  making it suitable for customer segmentation, location analysis, and joining with other tables.

--  Business Recommendation
-- Maintain consistent data types and data validation while ingesting new customer records to ensure accurate reporting and efficient joins across related tables.

-------------------------------------------------------------
-- 2,Get the time range between which the orders were placed.

SELECT
MIN(order_purchase_timestamp) AS first_order_time,
MAX(order_purchase_timestamp) AS last_order_time
FROM
`dataset.orders`;

-- Insight
-- The dataset covers over 2 years (September 2016 to October 2018), providing sufficient historical data to analyze sales trends, seasonality, and customer purchasing behavior over time.

-- Business Recommendation
-- Use this historical data to identify seasonal demand patterns and improve inventory planning, marketing campaigns, and workforce allocation during peak sales periods.

-------------------------------------------------------------


-- 3. Count the Cities & States of customers who ordered during the given period.


SELECT
count(distinct(customer_city)) as No_of_City,
count(distinct(customer_state)) as No_of_States
FROM
`dataset.customers`;


-- Insight
-- Target Brazil serves customers across 27 states and 4,119 cities, indicating a broad nationwide presence and a highly diverse customer base.

--  Business Recommendation
-- Optimize regional logistics, warehouse distribution, and targeted marketing campaigns based on customer concentration to improve delivery efficiency and customer satisfaction.






