-- Que 5. Analysis based on sales, freight and delivery time.

-- 1.Find the no. of days taken to deliver each order from the order’s purchase date as delivery time.

-- Also, calculate the difference (in days) between the estimated & actual delivery date of
-- an order.
-- Do this in a single query.
-- You can calculate the delivery time and the difference between the estimated & actual
-- delivery date using the given formula:
-- ○ time_to_deliver = order_delivered_customer_date -
-- order_purchase_timestamp
-- ○ diff_estimated_delivery = order_delivered_customer_date -
-- order_estimated_delivery_date

SELECT
order_id,
DATE(order_purchase_timestamp) AS purchase_date,
DATE(order_delivered_customer_date) AS delivered_date,
DATE(order_estimated_delivery_date) AS estimated_date,
DATE_DIFF(order_delivered_customer_date, order_purchase_timestamp, DAY) AS
time_to_deliver,
DATE_DIFF(order_delivered_customer_date, order_estimated_delivery_date, DAY)
AS diff_estimated_delivery
FROM dataset.orders
WHERE order_delivered_customer_date IS NOT NULL
ORDER BY time_to_deliver DESC;

-- Insights:

-- Most orders are delivered within the expected timeframe, while a small number of orders experience significant delivery delays.
-- The gap between actual and estimated delivery dates helps identify whether deliveries are early or delayed.

-------------------------------------------------------------------------------------------------------------------------------


-- 2. Find out the top 5 states with the highest & lowest average freight value.

SELECT
c.customer_state,
AVG(oi.freight_value) AS avg_freight
FROM
`dataset.order_items` oi
JOIN
`dataset.orders` o ON oi.order_id = o.order_id
JOIN
`dataset.customers` c ON o.customer_id = c.customer_id
GROUP BY
c.customer_state
ORDER BY
avg_freight DESC
LIMIT 5;

-- Insights
-- RR (Roraima) has the highest average freight cost (~42.98), making it the most expensive state for shipping.
-- Most of the top five states (RR, RO, AC) are located in the North region of Brazil, where transportation infrastructure is more challenging.
-- High freight costs are likely due to longer delivery distances, lower shipment volumes, and limited logistics connectivity.
-- Shipping to these states can reduce overall profit margins if freight costs are not managed effectively.



