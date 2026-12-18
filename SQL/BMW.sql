--TO CREATE DB
create database BMW
--TO CREATE TABLE
create table sales(ID INT UNIQUE,MODEL VARCHAR(20),SEGMENT VARCHAR(30),PRICE DECIMAL(10,2))
--TO INSERT VALUES INTO CREATED TABLE WHICH IS EMPTY
INSERT INTO sales(ID,MODEL,SEGMENT,PRICE)
Values(101,'3 series','fuel',500),
(102,'5 series','Ev',520),
(103,'M2 series','Petrol',600),
--TO READ THE TABLE
Select *
from sales
--TO ADD COLUMN TO EXISTING TABLE 
alter table sales add QUANTITY INT
--TO UPDATE VALUES IN A SIGLE COLUMM
UPDATE sales set QUANTITY = 2 WHERE ID = '101'
--TO UPDATE A SINLE COL FOR MULTIPLE ROWS
UPDATE sales set QUANTITY = 1 WHERE ID IN (103,102)
--TO ADD "MULTIPLE COLUMN" TO EXISTING TABLE 
alter table sales add STATE CHAR(20), COUNTRY CHAR(20)
--TO UPDATE MULTIPLE COL IN EXISTING ROWS
UPDATE sales 
set STATE = 'TG', 
COUNTRY = 'INDIA'

alter table sales add CODE INT
--TO ADD VALUES TO THE CTREATED COLUMNS TO HAVE SAME VALUES
UPDATE sales set CODE = 1999
--TO REMOVE VALUES FROM CELLS 
UPDATE sales set CODE = NUll
--TO REMOVE SPECIFIC COLUMN 
alter table sales Drop Column CODE
--To Remove specific row we use delete
delete from sales
where id = 102

Select *
from sales




