SQL queries and operators for EcommerceDB analytics

📌 Overview
This repository contains SQL practice scripts for an EcommerceDB schema. It demonstrates query techniques and operator usage to analyze product and sales data, ranging from fundamentals to exam‑level mixed conditions.

🔑 Key Features
DISTINCT & Aliasing (AS) – Extract unique product names and IDs with clear column naming.

WHERE Clause Filtering – Query products based on price thresholds and conditions.

Comparison Operators – Identify sales records with specific quantities.

Arithmetic Operators – Perform calculations on columns (e.g., price adjustments, adding constants to sales amounts).

Logical Operators – Combine conditions with AND / OR for flexible filtering.

NULL Checks – Use IS NULL / IS NOT NULL to validate missing product IDs.

IN / NOT IN – Retrieve products by specific IDs or exclude certain IDs.

BETWEEN / NOT BETWEEN – Filter products within or outside price ranges.

LIKE / NOT LIKE – Search product names by patterns (starts with “M”, ends with “e”, contains “phone”, excludes “S”).

Mixed Queries (Exam Level) – Combine multiple conditions (e.g., price ranges with name patterns, sales quantity ranges, product IDs with price filters).

🛠️ Tech Stack
Database: SQL Server / MySQL (EcommerceDB schema)

Queries: SELECT, DISTINCT, AS, WHERE, Comparison, Arithmetic, Logical, NULL, IN/NOT IN, BETWEEN, LIKE, Mixed Conditions

🎯 Learning Outcomes
Hands‑on practice with SQL fundamentals and advanced filtering

SAMPLE QUERIES
use EcommerceDB;
-- DISTINCT AND AS
select distinct product_name as Product_Name
from product;
select distinct product_id 
from product;
select price as Product_Price
from product;
-- WHERE CLAUSE
select price
from product
where price >10000;

select *
from product
where price<5000;

select *
from sales
where quantity=2;
-- COMPARISION OPERATORS
select *
from product
where price>=15000;

select *
from sales
where quantity<>2;

-- ARIRHMETIC OPERATORS
select product_name, price + (price * 1.0) as increased_price
from product;

select sale_amount + 500 as adding500
from sales;
-- LOGICAL OPERATORS
select * from product
where price>5000 and price<50000;

select * from sales
where quantity=2 or quantity=4;

select * from product
where price<>20000;
-- IS NULL / IS NOT NULL
select * from product
where product_id is NULL;

select * from product
where price is NOT NULL;

-- IN / NOT IN
select * from product
where product_id IN (1,3,5);

select * from product
where product_id NOT IN (2,4,6);
-- BETWEEN / NOT BETWEEN
select * from product
where price BETWEEN 1000 and 20000;

select * from product
where price NOT BETWEEN 5000 and 50000;
-- LIKE / NOT LIKE
select * from product
where product_name LIKE 'M%'; -- START WITH M

select * from product
where product_name LIKE '%e';  -- END WITH E

select * from product
where product_name LIKE '%phone%';    -- CONTAIN PHONE

select * from product
where product_name NOT LIKE 'S%';     -- NOT START WITH S
-- MIXED QUESTION (EXAM LEVEL)
select * from product
where price BETWEEN 1000 and 20000
And product_name LIKE 'M%';

select * from sales
where quantity BETWEEN 2 and 10;

select * from product 
where product_id IN (1,2,3)
And Price>5000;

select distinct quantity as sale_quantities
from sales;

Ability to combine multiple conditions for real‑world query scenarios

Strong foundation for building analytics workflows and dashboards
