-- 1. Get the month on month no. of orders placed in each state.

SELECT
c.customer_state,
EXTRACT(YEAR FROM o.order_purchase_timestamp) AS order_year,
EXTRACT(MONTH FROM o.order_purchase_timestamp) AS order_month,
COUNT(o.order_id) AS total_orders
FROM dataset.orders AS o
JOIN dataset.customers AS c
ON o.customer_id = c.customer_id
GROUP BY c.customer_state, order_year, order_month
ORDER BY c.customer_state, order_year, order_month;

-- Insights
-- Orders rise significantly in 2017–2018, showing overall growth of e-commerce.
-- Sao Paulo (SP), Rio de Janeiro (RJ), and Minas Gerais (MG) dominate total order
-- volume.

-- There’s a clear seasonal spike around November–December, possibly due to holiday
-- shopping and Black Friday promotions.

    
-----------------------------------------------------------------------


-- 2.How are the customers distributed across all the states?

SELECT
customer_state,
COUNT(DISTINCT customer_id) AS total_customers
FROM dataset.customers
GROUP BY customer_state
ORDER BY total_customers DESC;


-- Insights:
-- Sao Paulo (SP) has the highest number of customers, contributing the largest share of
-- the platform’s user base.

-- Rio de Janeiro (RJ) and Minas Gerais (MG) follow next — showing concentration of
-- e-commerce users in Southeast Brazil, which is also the country’s most developed
-- region.

-- The North and Northeast regions (like AM, PA, MA) show comparatively fewer
-- customers — indicating lesser e-commerce penetration there.


-------------------------------------------------------------------------------------------


