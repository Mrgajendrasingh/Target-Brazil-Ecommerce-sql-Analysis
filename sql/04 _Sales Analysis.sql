-- Impact on Economy: Analyze the money movement by e-commerce by looking at order, prices, freight and others.

-- 1. Get the % increase in the cost of orders from year 2017 to 2018 (include months between Jan to Aug only).
--  You can use the "payment_value" column in the payments table to get the cost of orders.

WITH yearly_cost AS (
    SELECT
        EXTRACT(YEAR FROM o.order_purchase_timestamp) AS order_year,
        SUM(p.payment_value) AS total_payment
    FROM `dataset.orders` AS o
    JOIN `dataset.payments` AS p
        ON o.order_id = p.order_id
    WHERE EXTRACT(MONTH FROM o.order_purchase_timestamp) BETWEEN 1 AND 8
    GROUP BY order_year
)

SELECT
    ROUND(
        (
            (
                MAX(CASE WHEN order_year = 2018 THEN total_payment END)
                -
                MAX(CASE WHEN order_year = 2017 THEN total_payment END)
            )
            /
            MAX(CASE WHEN order_year = 2017 THEN total_payment END)
        ) * 100,
        2
    ) AS percent_increase
FROM yearly_cost;

-- A positive % increase shows growth in online spending → indicating higher e-commerce
-- adoption, more customers, or higher order values.
-- If you also compare number of orders, you can see whether the growth came from:
-- ● More customers, or
-- ● Higher average spending per order.

--------------------------------------------------------------------------------------------

-- 2. Calculate the Total & Average value of order price for each state.

SELECT
c.customer_state,
ROUND(SUM(p.payment_value), 2) AS total_order_value,
ROUND(AVG(p.payment_value), 2) AS avg_order_value
FROM dataset.orders AS o
JOIN dataset.customers AS c
ON o.customer_id = c.customer_id
JOIN dataset.payments AS p
ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_order_value DESC;

-- Insight:
-- São Paulo (SP) leads by a large margin — both in total spending and average order
-- value, showing its strong e-commerce presence.

-- Rio de Janeiro (RJ) and Minas Gerais (MG) follow closely — again reflecting Brazil’s
-- southeast region dominance.

-- States from the North/Northeast (e.g., AM, PA, CE) usually show smaller totals — due
-- to lower population and e-commerce reach.

------------------------------------------------------------------------------------------------

-- 3. Calculate the Total & Average value of order freight for each state.

SELECT
c.customer_state,
ROUND(SUM(i.freight_value), 2) AS total_freight_value,
ROUND(AVG(i.freight_value), 2) AS avg_freight_value
FROM dataset.orders AS o
JOIN dataset.customers AS c
ON o.customer_id = c.customer_id
JOIN dataset.order_items AS i
ON o.order_id = i.order_id
GROUP BY c.customer_state
ORDER BY total_freight_value DESC;

-- Insights:
-- 1.Freight cost is often higher for remote states (North & Northeast) due to longer
-- delivery distances.

-- 2.SP and RJ again top in total freight — not because of high per-order cost, but due to
-- large order volume.

-- 3.You can calculate freight % of total order cost later for deeper logistics efficiency
-- insights.

