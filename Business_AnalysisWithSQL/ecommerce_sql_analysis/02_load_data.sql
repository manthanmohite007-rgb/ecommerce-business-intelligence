-- 02_load_data.sql
-- Place the nine CSV files in ./data and run this script from the repository root.
-- Enable LOCAL INFILE in your MySQL client/connection before running if required.

USE ecommerce_analytics_1;

LOAD DATA LOCAL INFILE './data/customers.csv'
INTO TABLE customers_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, customer_signup_date, gender, @age, age_group, state, city,
 pincode_prefix, customer_segment, @preferred_device, preferred_payment_method,
 acquisition_channel, total_orders, total_spend, @last_order_date,
 average_order_value, customer_status, loyalty_tier)
SET age = NULLIF(TRIM(@age), ''),
    preferred_device = NULLIF(TRIM(@preferred_device), ''),
    last_order_date = NULLIF(TRIM(@last_order_date), '');

LOAD DATA LOCAL INFILE './data/products.csv'
INTO TABLE products_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, product_name, category, subcategory, brand, price, cost_price,
 discount_range, @rating_average, rating_count, stock_quantity,
 product_launch_date, product_type, return_rate_baseline)
SET rating_average = NULLIF(TRIM(@rating_average), '');

LOAD DATA LOCAL INFILE './data/marketing_campaigns.csv'
INTO TABLE marketing_campaigns_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE './data/orders.csv'
INTO TABLE orders_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_date, order_time, order_status, shipping_method,
 delivery_city, delivery_state, @coupon_code, discount_percentage,
 marketing_channel, subtotal, shipping_fee, tax_amount, final_amount, @campaign_id)
SET coupon_code = NULLIF(TRIM(@coupon_code), ''),
    campaign_id = NULLIF(TRIM(@campaign_id), '');

LOAD DATA LOCAL INFILE './data/order_items.csv'
INTO TABLE order_items_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE './data/payments.csv'
INTO TABLE payments_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE './data/shipments.csv'
INTO TABLE shipments_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(shipment_id, order_id, warehouse_city, delivery_city, shipping_method,
 dispatch_date, expected_delivery_date, @actual_delivery_date, @delivery_days,
 delivery_status, delayed_flag)
SET actual_delivery_date = NULLIF(TRIM(@actual_delivery_date), ''),
    delivery_days = NULLIF(TRIM(@delivery_days), '');

LOAD DATA LOCAL INFILE './data/returns.csv'
INTO TABLE returns_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE './data/customer_reviews.csv'
INTO TABLE customer_reviews_1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(review_id, order_id, customer_id, product_id, review_date, rating,
 @review_sentiment, verified_purchase)
SET review_sentiment = NULLIF(TRIM(@review_sentiment), '');
