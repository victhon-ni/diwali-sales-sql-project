create database diwali_sales_db;
Go
use diwali_sales_db;
Go
select @@VERSION; 
select db_name() as current_databases;
CREATE TABLE diwali_sales

(
    User_ID INT,
    Cust_name VARCHAR(100),
    Product_ID VARCHAR(50),
    Gender VARCHAR(10),
    Age_Group VARCHAR(20),
    Age INT,
    Marital_Status INT,
    State VARCHAR(100),
    Zone VARCHAR(50),
    Occupation VARCHAR(100),
    Product_Category VARCHAR(100),
    Orders INT,
    Amount FLOAT
);
GO
select top 5*
from diwali_sales;
select * from diwali_sales;

use diwali_sales_db;
GO
bulk insert diwali_sales
from 'c:\users\prita\downloads\diwali_sales.csv.csv'
WITH
(
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR= '\n',
    TABLOCK
    
);
GO
--delete data---------------------


drop table diwali_sales;
GO

CREATE TABLE diwali_sales
(
    User_ID VARCHAR(50),
    Cust_name VARCHAR(100),
    Product_ID VARCHAR(50),
    Gender VARCHAR(20),
    Age_Group VARCHAR(20),
    Age VARCHAR(20),
    Marital_Status VARCHAR(20),
    State VARCHAR(100),
    Zone VARCHAR(50),
    Occupation VARCHAR(100),
    Product_Category VARCHAR(100),
    Orders VARCHAR(20),
    Amount VARCHAR(50)
);
GO

DROP TABLE diwali_sales;
GO

CREATE TABLE diwali_sales
(
    User_ID VARCHAR(50),
    Cust_name VARCHAR(100),
    Product_ID VARCHAR(50),
    Gender VARCHAR(20),
    Age_Group VARCHAR(20),
    Age VARCHAR(20),
    Marital_Status VARCHAR(20),
    State VARCHAR(100),
    Zone VARCHAR(50),
    Occupation VARCHAR(100),
    Product_Category VARCHAR(100),
    Orders VARCHAR(20),
    Amount VARCHAR(50),
    Status VARCHAR(50),
    unnamed1 VARCHAR(50)
);
GO


--data exploration--


select count(*) from diwali_sales;
select top 1 * from diwali_sales;


select count (*) as total_records
from diwali_sales;


select top 5 *
from diwali_sales;

select count(*)
from diwali_sales;

select distinct gender
from diwali_sales;

select count (*) as total_records
from diwali_sales;

select gender,
count(*) as total_customers
from diwali_sales
group by gender;

--state wise total sales 
select state,
sum(cast(amount as FLOAT)) as total_sales
from diwali_sales
group by state
order by total_sales DESC;

--TOP PRODUCT CATEGORIES--------------------------
--product category wise total sales

select product_category,
sum(cast(amount as FLOAT)) as total_sales
from diwali_sales
group by Product_Category
order by total_sales DESC;

--AGE GROUP WISE CUSTOMBERS------------------------------------------------

select age_group,
count(*) as total_customers
from diwali_sales
group by age_group
order by total_customers DESC;

--GENDER + AGE GROUP ANALYSIS----------------------------------------------
select gender,
age_group,
count(*) as total_customers
from diwali_sales
group by gender,Age_Group
order by total_customers DESC;

--GENDER WISE TOTAL SALES---------------------------------------------------
select gender,
sum(cast(amount as FLOAT)) as total_sales
from diwali_sales
group by Gender
order by total_sales DESC;

--0CCUPATION WISE TOTAL SALES-----------------------------------------------
select occupation,
sum(cast(amount as FLOAT)) as total_sales
from diwali_sales
group by Occupation
order by total_sales DESC;

--TOP 10 PRODUCT BY ORDERS--------------------------------------------------
select product_id,
sum(cast(Orders as INT)) as total_sales
from diwali_sales
group by product_id
order by total_sales DESC;

--MARITAL STATUS ANALYSIS--------------------------------------------------
select marital_status,
COUNT(*) as total_customers
FROM diwali_sales
group by marital_status;

--ZONE WISE SALES ----------------------------------------------------------
SELECT zone,
sum(CAST(amount as FLOAT)) as total_sales
from diwali_sales
group by zone 
ORDER BY total_sales DESC;




