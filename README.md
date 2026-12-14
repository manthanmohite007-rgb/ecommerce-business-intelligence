# E-Commerce Business Intelligence & Sales Analysis (MySQL)

An end-to-end SQL business analysis project focused on exploring e-commerce sales, customer behaviour, product performance, payment transactions, shipping operations, returns, and marketing campaign performance.

The project uses a relational database containing **9 interconnected tables and 100,000 orders**, with MySQL queries developed to answer 12 business-driven analytical questions.

## Project Overview

The objective of this project was to transform raw e-commerce data into meaningful business insights using SQL.

The analysis focuses on understanding revenue performance, identifying valuable customer segments, evaluating product categories, investigating delivery delays, and comparing marketing channel performance.

## Database Structure

The project consists of 9 relational tables:

1. `customers_1` – Customer profiles, segments, loyalty tiers, and customer status.
2. `products_1` – Product details, categories, and pricing information.
3. `orders_1` – Order-level information, dates, statuses, and customer references.
4. `order_items_1` – Individual products, quantities, and item-level revenue.
5. `payments_1` – Payment methods, transaction statuses, amounts paid, and refunds.
6. `shipments_1` – Shipping methods, delivery dates, delivery duration, and delay indicators.
7. `returns_1` – Product return cases, reasons, and refund amounts.
8. `customer_reviews_1` – Customer feedback and product reviews.
9. `marketing_campaigns_1` – Marketing channels, campaign costs, and campaign details.

## What This Project Covers

### 1. Database Design
- Designed a relational database with primary keys and foreign key relationships.
- Organised data into 9 interconnected tables.
- Used indexes to support relational queries and data retrieval.

### 2. Data Loading & Validation
- Imported CSV datasets into MySQL.
- Checked table row counts and duplicate primary keys.
- Investigated orphan records and missing or blank values.
- Validated relationships between tables.
- Examined stored totals against underlying records.

### 3. Business Analysis Using SQL

Developed 12 business-driven SQL questions covering:

| No. | Business Question |
|---:|---|
| 1 | What is the actual collected revenue? |
| 2 | How are sales performing month by month? |
| 3 | Which product categories generate the most revenue? |
| 4 | Which products are the best-selling products? |
| 5 | What is the distribution of order statuses? |
| 6 | Which customer segments generate the most revenue? |
| 7 | How valuable are repeat customers? |
| 8 | Which payment methods have the highest success rate? |
| 9 | Which shipping methods have the highest delivery delays? |
| 10 | What are the most common reasons for product returns? |
| 11 | Which marketing channels generate the best revenue compared with their costs? |
| 12 | Which high-value customers should the business focus on retaining? |

**SQL concepts used:**
- SELECT, WHERE, ORDER BY
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions (SUM, COUNT, AVG)
- CASE statements
- Subqueries
- Common Table Expressions (CTEs)

## Key Business Findings

The analysis revealed several useful business insights:

### Revenue Performance
- Successful payment transactions generated approximately **₹212.23 crore** in net payment revenue after recorded payment refunds.
- There were 82,137 successful payment transactions out of 100,000 payment records.

### Product Performance
- Electronics was the highest-revenue category, generating approximately **₹101.27 crore**.
- Fashion recorded the highest sales volume among product categories, with 81,403 units sold.

### Customer Behaviour
- Repeat customers generated approximately **₹201.90 crore**, contributing around **95.1% of successful-payment revenue** in the customer purchase analysis.
- Regular customers generated the highest total revenue among customer segments, while Premium customers had the highest average revenue per customer.

### Shipping & Returns
- Same-Day shipping recorded the highest observed delivery delay rate at **57.56%**.
- Size-related issues were the most common return reason, accounting for 2,201 return cases.

### Marketing Performance
- Direct/App recorded the highest attributed paid-revenue-to-campaign-cost ratio at **5.13**.
- Social Media – Facebook recorded a ratio of **0.93**, indicating attributed paid revenue was lower than campaign cost.

## Important Business Definitions

Revenue can have different meanings depending on order and payment status. This project distinguishes between:

- **Successful payment revenue:** Amount collected from transactions with a successful payment status.
- **Net payment revenue:** Amount paid minus recorded payment refunds.
- **Product revenue:** Revenue generated from individual order items.
- **Order value:** The order-level final amount, which may include components beyond product revenue.

These measures are not interchangeable. The analysis uses the relevant measure for each business question.

## Limitations & Assumptions

- Successful payment revenue is based on payment records with a `Success` status.
- Order status and payment status are treated as separate business attributes.
- Customer `total_spend` is a historical customer-level field and should not automatically be interpreted as net collected revenue or future customer value.
- Returns are recorded per return case, not by returned quantity. Therefore, return counts do not represent units returned.
- Payment refund amounts and return-table refund amounts operate at different levels and should not be combined without careful reconciliation.
- Campaign revenue-to-cost ratio represents attributed paid revenue compared with campaign cost. It does not establish causation, incremental revenue, profit, or marketing ROI.
- Delivery delay analysis uses delivered shipments with available delivery information.
- The dataset represents the available historical records and may not reflect the complete behaviour of a real-world e-commerce business.

## Repository Structure

```text
ecommerce-business-intelligence/
│
├── customer_csv.zip
│
└── ecommerce_sql_analysis/
    ├── 01_schema.sql
    ├── 02_load_data.sql
    ├── 03_data_validation.sql
    ├── 04_business_analysis.sql
    └── README.md
```

## How to Run the Project

### Requirements
- MySQL Server
- MySQL Workbench or another MySQL client
- CSV dataset included in `customer_csv.zip`

### Execution Steps

**Step 1 – Download the Repository**

Download or clone the repository to your local machine.

**Step 2 – Extract the Dataset**

Extract `customer_csv.zip` so that the CSV files are accessible on your computer.

**Step 3 – Create the Database**

Run:

`01_schema.sql`

This creates the database, tables, primary keys, foreign keys, and indexes.

**Step 4 – Load the Data**

Run:

`02_load_data.sql`

Update the CSV file paths in the script to match your local extracted dataset folder. Enable `local_infile` in MySQL before importing the data.

**Step 5 – Validate the Data**

Run:

`03_data_validation.sql`

This performs data quality checks, including row counts, duplicate keys, missing values, and relationship validation.

**Step 6 – Execute Business Analysis**

Run:

`04_business_analysis.sql`

This executes the 12 SQL queries developed to answer the business questions.

## Tools & Technologies

- **Database:** MySQL
- **Query Language:** SQL
- **SQL Concepts:** Joins, CTEs, subqueries, aggregations, CASE statements
- **Data Validation:** SQL-based data quality checks
- **Version Control:** Git and GitHub

## Author

**Manthan Mohite**

Data Analytics | SQL | MySQL | Business Intelligence

LinkedIn: [www.linkedin.com/in/manthan-mohite-b26909219]
