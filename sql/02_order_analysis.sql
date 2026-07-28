-- 1. Is there a growing trend in the no. of orders placed over the past years?

SELECT
EXTRACT(YEAR FROM order_purchase_timestamp) AS order_year,
COUNT(order_id) AS total_orders
FROM `dataset.orders`
GROUP BY order_year
ORDER BY order_year;


-- Insight
-- Target's order volume showed a strong upward trend, increasing from 329 orders in 2016 to 45,101 in 2017 and 54,011 in 2018,
-- indicating rapid growth in its Brazil e-commerce business.

-- Note: The low count in 2016 (329 orders) is because the dataset starts from September 2016, so it doesn't represent a full year.

-- 💡 Business Recommendation
-- Prepare inventory, warehouse capacity, and logistics infrastructure to support the growing order volume, especially during high-demand periods,
-- to maintain delivery performance and customer satisfaction.

------------------------------------------------------------------------------------------

-- 2. Can we see some kind of monthly seasonality in terms of the no. of orders being
-- placed?  

SELECT
EXTRACT(YEAR FROM order_purchase_timestamp) AS order_year,
EXTRACT(MONTH FROM order_purchase_timestamp) AS order_month,
COUNT(order_id) AS total_orders
FROM dataset.orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;


-- Insights:

-- Insight 1
-- Order volume increased significantly from 2017 to 2018, indicating steady growth in Target Brazil's e-commerce business.

-- Insight 2
-- November 2017 recorded the highest number of orders (7,544), suggesting a strong seasonal spike likely driven by Black Friday and holiday shopping.

-- Insight 3
-- Order volume remained consistently high during the first eight months of 2018 (around 6,000–7,000 orders per month), indicating stable customer demand.

-- Insight 4
-- The sharp decline in September and October 2018 (16 and 4 orders) is due to the dataset ending in October 2018, so these months represent partial data rather than an actual drop in sales.


-- Business Recommendations

-- Recommendation 1
-- Increase inventory, warehouse capacity, and delivery resources before November and December to handle peak seasonal demand efficiently.

-- Recommendation 2
-- Launch promotional campaigns ahead of the festive season to maximize sales during high-demand months.

-------------------------------------------------------

-- 3.During what time of the day, do the Brazilian customers mostly place their orders?

-- (Dawn, Morning, Afternoon or Night)
-- 0-6 hrs : Dawn
-- 7-12 hrs : Mornings
-- 13-18 hrs : Afternoon
-- 19-23 hrs : Night


SELECT
CASE
WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 0 AND 6
THEN 'Dawn'
WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 7 AND 12
THEN 'Morning'
WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 13 AND 18
THEN 'Afternoon'
WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 19 AND 23
THEN 'Night'
END AS order_period,
COUNT(order_id) AS total_orders
FROM dataset.orders
GROUP BY order_period
ORDER BY total_orders DESC;


-- Insight 1
-- Afternoon (1 PM – 6 PM) is the busiest shopping period, accounting for 38,135 orders, indicating that customers are most active during the afternoon.

-- Insight 2
-- Night (7 PM – 11 PM) and Morning (7 AM – 12 PM) also show high purchasing activity, suggesting customers shop throughout the day with a preference after work hours.

-- Insight 3
-- Dawn (12 AM – 6 AM) records the lowest number of orders (5,242), indicating minimal customer activity during late-night hours.

-- Business Recommendations

-- Recommendation 1
-- Schedule promotional campaigns, flash sales, and marketing notifications during the afternoon and evening, when customer activity is highest, to maximize conversions.

-- Recommendation 2
-- Allocate customer support and website resources during peak shopping hours to ensure a smooth shopping experience and reduce response times.

-------------------------------------------------------------










