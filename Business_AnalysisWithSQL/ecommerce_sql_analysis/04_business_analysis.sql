-- 04_business_analysis.sql
-- 12 business questions for the e-commerce dataset.

USE ecommerce_analytics_1;

-- Q1. What is the actual collected revenue?
SELECT payment_status,
       COUNT(*) AS total_payments,
       ROUND(SUM(amount_paid), 2) AS total_amount_paid,
       ROUND(SUM(refund_amount), 2) AS total_refunds,
       ROUND(SUM(amount_paid - refund_amount), 2) AS net_payment_amount
FROM payments_1
GROUP BY payment_status
ORDER BY net_payment_amount DESC;

-- Q2. How are sales performing month by month?
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       COUNT(o.order_id) AS total_orders,
       SUM(p.payment_status = 'Success') AS successful_orders,
       ROUND(SUM(CASE WHEN p.payment_status = 'Success'
                      THEN p.amount_paid ELSE 0 END), 2) AS monthly_revenue
FROM orders_1 o
JOIN payments_1 p ON p.order_id = o.order_id
GROUP BY sales_month
ORDER BY sales_month;

-- Q3. Which product categories generate the most revenue?
SELECT p.category,
       ROUND(SUM(oi.item_revenue), 2) AS total_revenue,
       SUM(oi.quantity) AS units_sold
FROM order_items_1 oi
JOIN products_1 p ON p.product_id = oi.product_id
JOIN payments_1 pay ON pay.order_id = oi.order_id
WHERE pay.payment_status = 'Success'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Q4. Which products are the best-selling products?
SELECT p.product_name, p.category,
       SUM(oi.quantity) AS total_units_sold,
       ROUND(SUM(oi.item_revenue), 2) AS total_revenue
FROM order_items_1 oi
JOIN products_1 p ON p.product_id = oi.product_id
JOIN payments_1 pay ON pay.order_id = oi.order_id
WHERE pay.payment_status = 'Success'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_units_sold DESC
LIMIT 10;

-- Q5. What is the distribution of order statuses?
SELECT order_status,
       COUNT(*) AS total_orders,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders_1), 2) AS percentage_of_orders
FROM orders_1
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q6. Which customer segments generate the most revenue?
SELECT c.customer_segment,
       COUNT(DISTINCT c.customer_id) AS total_customers,
       COUNT(p.order_id) AS successful_orders,
       ROUND(SUM(p.amount_paid), 2) AS total_revenue,
       ROUND(SUM(p.amount_paid) / COUNT(DISTINCT c.customer_id), 2) AS revenue_per_customer
FROM customers_1 c
JOIN orders_1 o ON o.customer_id = c.customer_id
JOIN payments_1 p ON p.order_id = o.order_id
WHERE p.payment_status = 'Success'
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- Q7. How valuable are repeat customers?
SELECT customer_type,
       COUNT(*) AS customers,
       ROUND(SUM(total_revenue), 2) AS revenue,
       ROUND(AVG(total_revenue), 2) AS avg_customer_revenue
FROM (
    SELECT o.customer_id,
           CASE WHEN COUNT(*) = 1 THEN 'Single Order'
                ELSE 'Repeat Customer' END AS customer_type,
           SUM(p.amount_paid) AS total_revenue
    FROM orders_1 o
    JOIN payments_1 p ON p.order_id = o.order_id
    WHERE p.payment_status = 'Success'
    GROUP BY o.customer_id
) customer_data
GROUP BY customer_type
ORDER BY revenue DESC;

-- Q8. Which payment methods have the highest success rate?
SELECT payment_method,
       COUNT(*) AS total_transactions,
       SUM(payment_status = 'Success') AS successful_transactions,
       SUM(payment_status = 'Failed') AS failed_transactions,
       ROUND(100.0 * SUM(payment_status = 'Success') / COUNT(*), 2) AS success_rate_pct
FROM payments_1
GROUP BY payment_method
ORDER BY success_rate_pct DESC;

-- Q9. Which shipping methods have the highest delivery delays?
SELECT shipping_method,
       COUNT(*) AS delivered_shipments,
       SUM(delayed_flag) AS delayed_shipments,
       ROUND(AVG(delayed_flag) * 100, 2) AS delay_rate_pct,
       ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM shipments_1
WHERE actual_delivery_date IS NOT NULL
GROUP BY shipping_method
ORDER BY delay_rate_pct DESC;

-- Q10. What are the most common reasons for product returns?
SELECT return_reason,
       COUNT(*) AS total_return_cases,
       ROUND(SUM(refund_amount), 2) AS total_refund_amount,
       ROUND(AVG(refund_amount), 2) AS avg_refund_per_case
FROM returns_1
GROUP BY return_reason
ORDER BY total_return_cases DESC;

-- Q11. Which marketing channels generate the best revenue compared with costs?
WITH campaign_performance AS (
    SELECT m.campaign_id, m.channel, m.campaign_cost,
           SUM(CASE WHEN p.payment_status = 'Success'
                    THEN p.amount_paid ELSE 0 END) AS paid_revenue
    FROM marketing_campaigns_1 m
    LEFT JOIN orders_1 o ON o.campaign_id = m.campaign_id
    LEFT JOIN payments_1 p ON p.order_id = o.order_id
    GROUP BY m.campaign_id, m.channel, m.campaign_cost
)
SELECT channel,
       ROUND(SUM(campaign_cost), 2) AS total_campaign_cost,
       ROUND(SUM(paid_revenue), 2) AS paid_revenue,
       ROUND(SUM(paid_revenue) / NULLIF(SUM(campaign_cost), 0), 2) AS revenue_to_cost_ratio
FROM campaign_performance
GROUP BY channel
ORDER BY revenue_to_cost_ratio DESC;

-- Q12. Which high-value customers should the business focus on retaining?
SELECT loyalty_tier, customer_status,
       COUNT(*) AS total_customers,
       ROUND(SUM(total_spend), 2) AS historical_customer_spend,
       ROUND(AVG(total_spend), 2) AS avg_spend_per_customer
FROM customers_1
WHERE loyalty_tier IN ('Gold', 'Platinum')
  AND customer_status IN ('At Risk', 'Churned')
GROUP BY loyalty_tier, customer_status
ORDER BY historical_customer_spend DESC;
