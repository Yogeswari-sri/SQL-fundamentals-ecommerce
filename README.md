
📌 Overview
This repository contains SQL practice scripts for an EcommerceDB schema. It demonstrates query techniques and operator usage to analyze product and sales data, ranging from fundamentals to exam‑level mixed conditions.
---------------------------
🔑 Key Features
DISTINCT & Aliasing (AS) – Extract unique product names and IDs with clear column naming.

WHERE Clause Filtering – Query products based on price thresholds and conditions.

Comparison Operators – Identify sales records with specific quantities.

Arithmetic Operators – Perform calculations on columns (e.g., price adjustments, adding constants to sales amounts).

Logical Operators – Combine conditions with AND / OR for flexible filtering.
-----------------------------

NULL Checks – Use IS NULL / IS NOT NULL to validate missing product IDs.

IN / NOT IN – Retrieve products by specific IDs or exclude certain IDs.

BETWEEN / NOT BETWEEN – Filter products within or outside price ranges.

---------------------------

LIKE / NOT LIKE – Search product names by patterns (starts with “M”, ends with “e”, contains “phone”, excludes “S”).

Mixed Queries (Exam Level) – Combine multiple conditions (e.g., price ranges with name patterns, sales quantity ranges, product IDs with price filters).

---------------------------------------------

🛠️ Tech Stack
Database: SQL Server / MySQL (EcommerceDB schema)

Queries: SELECT, DISTINCT, AS, WHERE, Comparison, Arithmetic, Logical, NULL, IN/NOT IN, BETWEEN, LIKE, Mixed Conditions.

-----------------------------------

🎯 Learning Outcomes
Hands‑on practice with SQL fundamentals and advanced filtering

SAMPLE QUERIES
use EcommerceDB;
-- DISTINCT AND AS
select distinct product_name as Product_Name
from product;
<img width="1593" height="729" alt="image" src="https://github.com/user-attachments/assets/9bbdda62-d3fb-445a-b539-b56cdee3b70a" />

------------------------------------------

select distinct product_id 
from product;
<img width="1600" height="729" alt="image" src="https://github.com/user-attachments/assets/0eab1bd8-f99d-4808-99d5-0f5ab3dc5ec3" />

select price as Product_Price
from product;
<img width="1600" height="759" alt="image" src="https://github.com/user-attachments/assets/7a640d25-00e8-426b-8ecc-8343e481707d" />

---------------------------------

-- WHERE CLAUSE
select price
from product
where price >10000;
<img width="1600" height="780" alt="image" src="https://github.com/user-attachments/assets/94dcebac-3181-4200-bede-8f9040b173e0" />

select *
from product
where price<5000;
<img width="1600" height="795" alt="image" src="https://github.com/user-attachments/assets/6ba106cb-3059-4588-946f-06a70254e899" />

select *
from sales
where quantity=2;
<img width="1600" height="827" alt="image" src="https://github.com/user-attachments/assets/eb47380c-d26d-4559-818c-487dd049b16a" />

-- COMPARISION OPERATORS
select *
from product
where price>=15000;
<img width="1600" height="857" alt="image" src="https://github.com/user-attachments/assets/f12cfaee-e109-4a54-ab59-9086a7b74cb2" />

select *
from sales
where quantity<>2;
<img width="1600" height="847" alt="image" src="https://github.com/user-attachments/assets/301c7eed-b4e5-44e9-a55d-0ebde8b517d7" />

-- ARIRHMETIC OPERATORS
select product_name, price + (price * 1.0) as increased_price
from product;

select sale_amount + 500 as adding500
from sales;
<img width="1600" height="854" alt="image" src="https://github.com/user-attachments/assets/8b5aff6c-0041-41bc-a8cf-496dd2f8a33e" />

-- LOGICAL OPERATORS
select * from product
where price>5000 and price<50000;
<img width="1596" height="842" alt="image" src="https://github.com/user-attachments/assets/fe6fde9b-96f7-479d-b65f-e6673f1f747a" />

select * from sales
where quantity=2 or quantity=4;
<img width="1596" height="847" alt="image" src="https://github.com/user-attachments/assets/506c8363-6686-4e4b-bb49-cd432c833087" />

select * from product
where price<>20000;
<img width="1600" height="854" alt="image" src="https://github.com/user-attachments/assets/cf3c798a-547e-45c6-8e3a-771085f4045c" />

-- IS NULL / IS NOT NULL
select * from product
where product_id is NULL;
<img width="1600" height="845" alt="image" src="https://github.com/user-attachments/assets/fd457300-b2a6-4e7f-ae23-becd8158aabe" />

select * from product
where price is NOT NULL;
<img width="1600" height="842" alt="image" src="https://github.com/user-attachments/assets/4974c2c4-851d-4824-b217-f5f9a62c2071" />

-------------------------

-- IN / NOT IN
select * from product
where product_id IN (1,3,5);
<img width="1600" height="900" alt="image" src="https://github.com/user-attachments/assets/54d4107a-36f4-4f57-88de-4b287fb1dedf" />

select * from product
where product_id NOT IN (2,4,6);
<img width="1591" height="842" alt="image" src="https://github.com/user-attachments/assets/c27311ad-fd57-40a6-9793-0a10f56fdbb5" />

------------------------

-- BETWEEN / NOT BETWEEN
select * from product
where price BETWEEN 1000 and 20000;
<img width="1600" height="842" alt="image" src="https://github.com/user-attachments/assets/387d56fc-262d-4850-8456-8e3a8b5222f9" />

select * from product
where price NOT BETWEEN 5000 and 50000;
<img width="1596" height="852" alt="image" src="https://github.com/user-attachments/assets/a7f86cae-d620-4aa0-8dd4-f6b9d4595087" />

------------------------

-- LIKE / NOT LIKE
select * from product
where product_name LIKE 'M%'; -- START WITH M
<img width="1567" height="849" alt="image" src="https://github.com/user-attachments/assets/8de859e5-9837-4a15-befc-3d2073be06f9" />

select * from product
where product_name LIKE '%e';  -- END WITH E
<img width="1600" height="852" alt="image" src="https://github.com/user-attachments/assets/d2dbb059-f7c4-42ea-811e-6ba5b056b487" />

select * from product
where product_name LIKE '%phone%';    -- CONTAIN PHONE
<img width="1583" height="850" alt="image" src="https://github.com/user-attachments/assets/fcb2b771-1a26-4c9f-9e69-fe8ebde91499" />

----------------------------------

select * from product
where product_name NOT LIKE 'S%';     -- NOT START WITH S
<img width="1600" height="852" alt="image" src="https://github.com/user-attachments/assets/a3fcf01e-7e95-4d17-8555-d5d7c49f3e42" />

-- MIXED QUESTION (EXAM LEVEL)
select * from product
where price BETWEEN 1000 and 20000
And product_name LIKE 'M%';
<img width="1596" height="854" alt="image" src="https://github.com/user-attachments/assets/9b020bdb-80b6-4328-b895-956459ba47e9" />

select * from sales
where quantity BETWEEN 2 and 10;
<img width="1596" height="849" alt="image" src="https://github.com/user-attachments/assets/14a647cc-25c4-47db-8327-a2cbafb7f264" />

select * from product 
where product_id IN (1,2,3)
And Price>5000;
<img width="1600" height="845" alt="image" src="https://github.com/user-attachments/assets/5f22a69f-f2ef-4b35-b38d-7d2f3e816fcc" />

select distinct quantity as sale_quantities
from sales;
<img width="1600" height="858" alt="image" src="https://github.com/user-attachments/assets/e964bb72-2660-4713-a9c2-edf38810aea7" />

Ability to combine multiple conditions for real‑world query scenarios

Strong foundation for building analytics workflows and dashboards
