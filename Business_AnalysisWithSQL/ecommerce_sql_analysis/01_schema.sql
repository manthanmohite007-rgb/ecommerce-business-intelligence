-- 01_schema.sql
-- Create the ecommerce analytics database and its relational tables.
-- WARNING: This script drops existing project tables before recreating them.

CREATE DATABASE IF NOT EXISTS ecommerce_analytics_1;
USE ecommerce_analytics_1;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS customer_reviews_1, returns_1, shipments_1, payments_1,
                     order_items_1, orders_1, marketing_campaigns_1,
                     products_1, customers_1;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers_1 (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_signup_date DATE,
    gender VARCHAR(20),
    age INT,
    age_group VARCHAR(20),
    state VARCHAR(100),
    city VARCHAR(100),
    pincode_prefix VARCHAR(10),
    customer_segment VARCHAR(50),
    preferred_device VARCHAR(50),
    preferred_payment_method VARCHAR(50),
    acquisition_channel VARCHAR(50),
    total_orders INT,
    total_spend DECIMAL(12,2),
    last_order_date DATE,
    average_order_value DECIMAL(12,2),
    customer_status VARCHAR(50),
    loyalty_tier VARCHAR(50),
    INDEX idx_customers_state (state),
    INDEX idx_customers_segment (customer_segment),
    INDEX idx_customers_signup (customer_signup_date)
);

CREATE TABLE products_1 (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(50),
    subcategory VARCHAR(50),
    brand VARCHAR(50),
    price DECIMAL(12,2),
    cost_price DECIMAL(12,2),
    discount_range VARCHAR(30),
    rating_average DECIMAL(3,2),
    rating_count INT,
    stock_quantity INT,
    product_launch_date DATE,
    product_type VARCHAR(50),
    return_rate_baseline DECIMAL(5,4),
    INDEX idx_products_category (category),
    INDEX idx_products_brand (brand)
);

CREATE TABLE marketing_campaigns_1 (
    campaign_id VARCHAR(50) PRIMARY KEY,
    campaign_name VARCHAR(100),
    channel VARCHAR(30),
    campaign_start_date DATE,
    campaign_end_date DATE,
    campaign_type VARCHAR(30),
    target_segment VARCHAR(50),
    discount_percentage DECIMAL(5,2),
    conversions INT,
    revenue_generated DECIMAL(14,2),
    impressions INT,
    clicks INT,
    campaign_cost DECIMAL(14,2),
    roi DECIMAL(10,4)
);

CREATE TABLE orders_1 (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_date DATE,
    order_time TIME,
    order_status VARCHAR(30),
    shipping_method VARCHAR(30),
    delivery_city VARCHAR(100),
    delivery_state VARCHAR(100),
    coupon_code VARCHAR(50),
    discount_percentage DECIMAL(5,2),
    marketing_channel VARCHAR(50),
    subtotal DECIMAL(12,2),
    shipping_fee DECIMAL(12,2),
    tax_amount DECIMAL(12,2),
    final_amount DECIMAL(12,2),
    campaign_id VARCHAR(50),
    INDEX idx_orders_customer (customer_id),
    INDEX idx_orders_date (order_date),
    INDEX idx_orders_status (order_status),
    INDEX idx_orders_campaign (campaign_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers_1(customer_id),
    CONSTRAINT fk_orders_campaign FOREIGN KEY (campaign_id)
        REFERENCES marketing_campaigns_1(campaign_id)
);

CREATE TABLE order_items_1 (
    order_item_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    product_id VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount_percentage DECIMAL(5,2),
    item_revenue DECIMAL(12,2),
    item_cost DECIMAL(12,2),
    profit DECIMAL(12,2),
    INDEX idx_items_order (order_id),
    INDEX idx_items_product (product_id),
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders_1(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products_1(product_id)
);

CREATE TABLE payments_1 (
    payment_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    amount_paid DECIMAL(12,2),
    transaction_fee DECIMAL(12,2),
    refund_amount DECIMAL(12,2),
    INDEX idx_payments_order (order_id),
    INDEX idx_payments_status (payment_status),
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders_1(order_id)
);

CREATE TABLE shipments_1 (
    shipment_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    warehouse_city VARCHAR(100),
    delivery_city VARCHAR(100),
    shipping_method VARCHAR(30),
    dispatch_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    delivery_days INT,
    delivery_status VARCHAR(30),
    delayed_flag INT,
    INDEX idx_shipments_order (order_id),
    INDEX idx_shipments_status (delivery_status),
    CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders_1(order_id)
);

CREATE TABLE returns_1 (
    return_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    return_date DATE,
    return_reason VARCHAR(100),
    refund_amount DECIMAL(12,2),
    return_status VARCHAR(30),
    INDEX idx_returns_order (order_id),
    INDEX idx_returns_customer (customer_id),
    INDEX idx_returns_product (product_id),
    CONSTRAINT fk_returns_order FOREIGN KEY (order_id) REFERENCES orders_1(order_id),
    CONSTRAINT fk_returns_customer FOREIGN KEY (customer_id) REFERENCES customers_1(customer_id),
    CONSTRAINT fk_returns_product FOREIGN KEY (product_id) REFERENCES products_1(product_id)
);

CREATE TABLE customer_reviews_1 (
    review_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    review_date DATE,
    rating INT,
    review_sentiment VARCHAR(30),
    verified_purchase VARCHAR(10),
    INDEX idx_reviews_order (order_id),
    INDEX idx_reviews_customer (customer_id),
    INDEX idx_reviews_product (product_id),
    CONSTRAINT fk_reviews_order FOREIGN KEY (order_id) REFERENCES orders_1(order_id),
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES customers_1(customer_id),
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products_1(product_id)
);
