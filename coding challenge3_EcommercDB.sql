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