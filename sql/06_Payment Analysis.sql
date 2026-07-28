-- 1. Find the month on month no. of orders placed using different payment types.

SELECT
FORMAT_DATE('%Y-%m', DATE(o.order_purchase_timestamp)) AS order_month,
p.payment_type,
COUNT(DISTINCT o.order_id) AS no_of_orders
FROM
`dataset.orders` o
JOIN
`dataset.payments` p
ON
o.order_id = p.order_id
GROUP BY
order_month, payment_type
order by order_month desc;


-- Insights

-- Insight 1
-- Credit cards remained the dominant payment method every month, consistently recording the highest number of orders, indicating strong customer preference for credit card transactions.

-- Insight 2
-- UPI (instant payments) was the second most preferred payment method and showed steady adoption throughout the analysis period, while debit card and voucher usage remained relatively low.

-- Insight 3
-- The increase in credit card and UPI transactions during November 2017 and January–August 2018 aligns with the overall growth in order volume, suggesting these payment methods contributed significantly to business growth.

-- Note: The low values for September and October 2018 are because the dataset contains only partial data for those months.

-- Business Recommendations

-- Recommendation 1
-- Continue promoting credit card and UPI payments through cashback offers, discounts, and EMI options, as they are the most preferred payment methods.

-- Recommendation 2
-- Partner with banks and digital payment providers to launch targeted promotional campaigns during peak shopping months (e.g., Black Friday) to further increase order volume.

-- Recommendation 3
-- Monitor the adoption of less-used payment methods (debit cards and vouchers) and evaluate whether maintaining them adds sufficient business value or whether targeted incentives are needed.

-----------------------------------------------------------------------------------------


-- 2: Which payment method generates the highest revenue?
-- Business Question
-- Find the total payment amount and number of orders for each payment type.

SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM `dataset.payments`
GROUP BY payment_type
ORDER BY total_revenue DESC;



-- Insight
-- Credit cards dominate customer payments, accounting for 76,505 orders and generating the highest revenue (12,542,084.19).
--  This indicates that customers strongly prefer using credit cards for online purchases.

-- Business Recommendation
-- Strengthen credit card partnerships by offering cashback, EMI options, and bank-specific discounts to increase customer conversions and encourage higher-value purchases while maintaining a smooth payment experience.
--------------------------------------------------------------------------------------------------------------------------------------------

-- 3:Which payment methods are most commonly used for installment purchases?
-- Business Question
-- Analyze the average number of installments and average payment value for each payment type.


SELECT
    payment_type,
    ROUND(AVG(payment_installments), 2) AS avg_installments,
    ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM `dataset.payments`
GROUP BY payment_type
ORDER BY avg_installments DESC;


-- Insight
-- Credit card is the only payment method widely used for installment purchases, with an average of 3.51 installments and the highest average payment value (163.32).
--  This suggests customers prefer using credit cards to finance higher-value purchases.

-- Business Recommendation
-- Promote EMI and installment offers on credit card payments, especially for high-value products. 
-- This can encourage larger purchases, improve customer affordability, and potentially increase average order value.
