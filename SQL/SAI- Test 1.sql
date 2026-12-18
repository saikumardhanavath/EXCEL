UPDATE employee
set salary =45000 
where employeeid ='101';

create table students
(student_id int,Student_Name Varchar(50),Age int(20),Gender char(20),Email varchar(100),Joining_Date Date);
insert into Students(student_id ,Student_Name,Age,Gender,Email,Joining_Date)
values(101,'sai',10,'Male','saikumar@gmail.com','01-01-2020')

Drop table  Employees;

create table Users
(User_Id int Primary key, Employee  Varchar(20) unique);

alter table students 
add Phone_Number varchar(15);

delete from products 
where Quantity =0;

create table BankAcounts
(Account_Id int Primary key,Salary Decimal(10,2) check(salary>0);

alter table Students alter column Student_Name varchar(100);

truncate table students;

create table employee
(EmpId int, Emp_Name char(50),Salary Decimal(20,3),Joining_Date date, Department char(20));

update customer 
set City = 'Banglore' 
where city ='Hyderabad';

create table Department
(Id int primary key, Department_Name varchar(10)not null)

delete from students where id ='105'

Exec sp_rename 'student.Phone_Number','Contact_Number','column';

create table Employee
(Id int primary key ,Name Varchar(10),Department_Id int,foreign key(Department_id)

create table Department
(Department_Id int,Name varchar(20),Salary Decimal(10,2))

ALTER TABLE customers DROP COLUMN email;

create table employee
(EmpId int primary key, Emp_Name char(50) not null,Salary Decimal(20,3) check(salary>0),Gender char(10) Default 'M');

create table Product
(Productid int Primary key,Productname varchar(50), Price Decimal(10,2), Quantity Int);

create table employee
(EmpId int primary key, Emp_Name char(50) not null,Salary Decimal(20,3) check(salary>10000),Gender char(10) Default 'M');

/*truncate is used for removing all values from table and table structure remain same
Delete is used to remove a particular record from table,col,row.
Drop is used to delete records and structure where as truncate is used to remove only records.

*****************-------------------------------------------------------------------------------------------*****************
Data Analytics is the process of collecting, cleaning, organizing, and analyzing data to find useful insights and make better business decisions.
| Type            | Meaning            | Example                                 |
| --------------- | ------------------ | --------------------------------------- |
| 1. Descriptive  | What happened?     | Sales decreased by 10%.                 |
| 2. Diagnostic   | Why did it happen? | Sales decreased due to fewer customers. |
| 3. Predictive   | What might happen? | Sales may increase next month.          |
| 4. Prescriptive | What should we do? | Offer discounts to increase sales.      |
**********************************************************************************************************************************
| Structured Data                      | Unstructured Data                      |
| ------------------------------------ | -------------------------------------- |
| Data organized in rows and columns.  | Data not organized in a fixed format.  |
| Has a predefined structure (schema). | Does not have a predefined structure.  |
| Easy to store and analyze using SQL. | Requires specialized tools to analyze. |
| Usually stored in databases.         | Usually stored in files, media, etc.   |

Examples

1. Structured Data:

Excel spreadsheets (Student marks, Employee details).
SQL database (Customer ID, Name, Email, Salary).

2. Unstructured Data:

Images and videos.
Emails, audio recordings and PDF documents.

-------------What is SQL?-----------

SQL (Structured Query Language) is a programming language used to store, manage, retrieve, and manipulate data in relational databases.

Example: Managing customer details, employee records, sales data, etc.

SQL commands are divided into different categories. Let's understand three important categories.

1. DDL – Data Definition Language

DDL is used to create, modify, and delete database structures such as tables.

Commands:

CREATE – Creates a new table.
ALTER – Modifies an existing table.
DROP – Deletes a table.
TRUNCATE – Deletes all records from a table.

Examples:

-- Create a table
CREATE TABLE customers (
    id INT,
    name VARCHAR(50),
    email VARCHAR(100)
);

-- Add a column
ALTER TABLE customers
ADD gender CHAR(1);

-- Delete a column
ALTER TABLE customers
DROP COLUMN email;

-- Delete the table
DROP TABLE customers;
2. DML – Data Manipulation Language

DML is used to insert, update, and delete data inside tables.

Commands:

INSERT – Adds new records.
UPDATE – Modifies existing records.
DELETE – Deletes specific records.

Examples:

-- Insert data
INSERT INTO customers (id, name)
VALUES (1, 'Sai');

-- Update data
UPDATE customers
SET name = 'Kumar'
WHERE id = 1;

-- Delete data
DELETE FROM customers
WHERE id = 1;
3. DQL – Data Query Language

DQL is used to retrieve or fetch data from database tables.

Command:

SELECT – Retrieves data.

Examples:

-- Fetch all records
SELECT * FROM customers;

-- Fetch specific columns
SELECT id, name
FROM customers;

-- Fetch records based on condition
SELECT *
FROM customers
WHERE gender = 'M';
Quick Revision for Interviews
Category	Full Form	Purpose	Commands
DDL	Data Definition Language	Structure	CREATE, ALTER, DROP, TRUNCATE
DML	Data Manipulation Language	Modify data	INSERT, UPDATE, DELETE
DQL	Data Query Language	Retrieve data	SELECT


-------Difference Between WHERE and HAVING in SQL--------------

Both WHERE and HAVING are used to filter data, but they work differently.

WHERE	HAVING
Filters individual rows.	Filters grouped records.
Used before GROUP BY.	Used after GROUP BY.
Generally used with columns.	Commonly used with aggregate functions.
Cannot directly use aggregate functions.	Can use aggregate functions like SUM(), COUNT(), AVG().
1. WHERE Example

Find customers whose gender is Male.

SELECT *
FROM customers
WHERE gender = 'M';

Here, WHERE filters individual rows.

2. HAVING Example

Find departments where the total salary is greater than 50,000.

SELECT department, SUM(salary)
FROM employees
GROUP BY department
HAVING SUM(salary) > 50000;

-------------PK VS FK----------

| Primary Key (PK)                           | Foreign Key (FK)                             |
| ------------------------------------------ | -------------------------------------------- |
| Uniquely identifies each row in a table.   | Connects two tables.                         |
| Cannot contain duplicate values.           | Can contain duplicate values.                |
| Cannot contain NULL values.                | Can contain NULL values (unless restricted). |
| Only one primary key constraint per table. | A table can have multiple foreign keys.      |
| Ensures entity integrity.                  | Ensures referential integrity.               |
Example

1. Customers Table (Parent Table)

Customer_ID (PK)	Name
101	Sai
102	Kumar
103	Ravi

2. Orders Table (Child Table)

Order_ID (PK)	Customer_ID (FK)	Amount
1	101	500
2	102	800
3	101	1000
SQL Example
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Amount INT,
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);
