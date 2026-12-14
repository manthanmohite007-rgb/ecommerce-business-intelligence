-- 03_data_validation.sql
-- Run after schema creation and CSV loading. Expected exception counts are 0.

USE ecommerce_analytics_1;

-- Confirm source row counts.
SELECT 'customers' AS table_name, COUNT(*) AS actual_rows, 25000 AS expected_rows FROM customers_1
UNION ALL SELECT 'products', COUNT(*), 550 FROM products_1
UNION ALL SELECT 'orders', COUNT(*), 100000 FROM orders_1
UNION ALL SELECT 'order_items', COUNT(*), 254331 FROM order_items_1
UNION ALL SELECT 'payments', COUNT(*), 100000 FROM payments_1
UNION ALL SELECT 'shipments', COUNT(*), 89681 FROM shipments_1
UNION ALL SELECT 'returns', COUNT(*), 12075 FROM returns_1
UNION ALL SELECT 'customer_reviews', COUNT(*), 77530 FROM customer_reviews_1
UNION ALL SELECT 'marketing_campaigns', COUNT(*), 151 FROM marketing_campaigns_1;

-- Check payment and shipment grain.
SELECT COUNT(*) AS orders_without_one_payment
FROM (
    SELECT o.order_id
    FROM orders_1 o
    LEFT JOIN payments_1 p ON p.order_id = o.order_id
    GROUP BY o.order_id
    HAVING COUNT(p.payment_id) <> 1
) x;

SELECT COUNT(*) AS orders_with_multiple_shipments
FROM (
    SELECT order_id
    FROM shipments_1
    GROUP BY order_id
    HAVING COUNT(*) > 1
) x;

-- Reconcile order totals and successful payments.
SELECT COUNT(*) AS orders_with_incorrect_final_amount
FROM orders_1
WHERE ABS(final_amount - (subtotal + shipping_fee + tax_amount)) > 0.01;

SELECT COUNT(*) AS successful_payments_not_matching_order_total
FROM payments_1 p
JOIN orders_1 o ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
  AND ABS(p.amount_paid - o.final_amount) > 0.01;

-- Confirm customer and campaign totals.
SELECT COUNT(*) AS customers_with_incorrect_total_spend
FROM customers_1 c
LEFT JOIN (
    SELECT customer_id, SUM(final_amount) AS total_spend
    FROM orders_1
    WHERE order_status <> 'Failed'
    GROUP BY customer_id
) x ON x.customer_id = c.customer_id
WHERE ABS(c.total_spend - COALESCE(x.total_spend, 0)) > 0.01;

SELECT COUNT(*) AS campaigns_with_incorrect_revenue
FROM marketing_campaigns_1 m
LEFT JOIN (
    SELECT campaign_id, SUM(final_amount) AS revenue
    FROM orders_1
    WHERE campaign_id IS NOT NULL
    GROUP BY campaign_id
) x ON x.campaign_id = m.campaign_id
WHERE ABS(m.revenue_generated - COALESCE(x.revenue, 0)) > 0.01;

-- Compare order status with payment status before defining revenue.
SELECT o.order_status, p.payment_status,
       COUNT(*) AS orders,
       ROUND(SUM(o.final_amount), 2) AS order_value,
       ROUND(SUM(p.amount_paid), 2) AS amount_paid,
       ROUND(SUM(p.refund_amount), 2) AS refund_amount
FROM orders_1 o
JOIN payments_1 p ON p.order_id = o.order_id
GROUP BY o.order_status, p.payment_status
ORDER BY o.order_status, p.payment_status;

-- Refund fields represent different levels; do not add these totals together.
SELECT 'Order-level refunds' AS refund_type,
       ROUND(SUM(refund_amount), 2) AS total_refund
FROM payments_1
UNION ALL
SELECT 'Item-level return refunds',
       ROUND(SUM(refund_amount), 2)
FROM returns_1;
