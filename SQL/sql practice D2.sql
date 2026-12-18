create database TATA
--TO CREATE TABLE
create table sales(ID INT UNIQUE,MODEL VARCHAR(20),SEGMENT VARCHAR(30),PRICE DECIMAL(10,2))
--TO INSERT VALUES INTO CREATED TABLE WHICH IS EMPTY

INSERT INTO sales(ID,MODEL,SEGMENT,PRICE)
Values(101,'3 series','fuel',500),
(102,'5 series','Ev',520),
(103,'M2 series','Petrol',600),

INSERT INTO sales(ID,MODEL,SEGMENT,PRICE)
Values(104,'M3 series','Ev',620)

Select Id AS Sales_ID
from sales

select distinct Id
from sales

Select top(2)*
from sales
order by Price Desc

select lower(Model)
from sales

select Upper(model)
from sales

Select*
from sales

select len(Model)
from sales

SELECT ROUND(520,1);

SELECT GETDATE();

SELECT Model,ISNULL(Model, '0') as Type from sales

select Current_Date


SELECT NULLIF(price, 0) AS price1
FROM Sales;

SELECT TRIM(Model) FRom sales

