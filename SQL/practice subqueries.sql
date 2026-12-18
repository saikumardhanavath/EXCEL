use CompanyDB

CREATE TABLE Employees10(
    EmpID INT,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

INSERT INTO Employees10 VALUES
(101, 'Rahul', 'IT', 45000),
(102, 'Amit', 'HR', 35000),
(103, 'Priya', 'IT', 55000),
(104, 'Sneha', 'Finance', 40000),
(105, 'Kiran', 'HR', 30000),
(106, 'Ravi', 'IT', 60000),
(107, 'Neha', 'Finance', 50000),
(108, 'Arjun', 'Sales', 32000),
(109, 'Pooja', 'Sales', 42000),
(110, 'Vikram', 'HR', 48000),
(111, 'Anil', 'Finance', 25000),
(112, 'Divya', 'IT', 38000),
(113, 'Suresh', 'Sales', 65000),
(114, 'Meena', 'HR', 52000),
(115, 'Varun', 'Finance', 45000);

/*1. Find employees whose salary is greater than the average salary.
2. Find the employee who earns the maximum salary.
3. Find employees whose salary is less than the average salary.
4. Find employees who earn more than Rahul's salary.
5. Find employees who work in the same department as Amit.  give me data solve this questions*/

select * from Employees10
select * from Employees10 where Salary > ( select avg(salary) from Employees10 )
select * from employees10 where Salary = ( select max(salary) from Employees10)
select * from Employees10 where Salary < ( select avg(salary) from Employees10 )
select * from employees10 where Salary > (select salary from Employees10 where EmpName = 'Rahul')
select * from Employees10 where  Department = ( select Department from Employees10 where EmpName = 'Amit')  

CREATE TABLE Departments10 (
    DeptID INT,
    Department VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO Departments10 VALUES
(1, 'IT', 'Hyderabad'),
(2, 'HR', 'Chennai'),
(3, 'Finance', 'Hyderabad'),
(4, 'Sales', 'Bangalore'),
(5, 'Marketing', 'Chennai');

/*6.	Find employees who work in departments located in Hyderabad. 
7.	Find employees whose salary is greater than ANY salary of HR employees. 
8.	Find employees whose salary is greater than ALL salaries of HR employees. 
9.	Find employees working in the same departments as employees located in Chennai. 
10.	Find employees whose salary matches ANY salary of Finance employees. */

select * from Departments10 where DeptID in ( select DeptID from Departments10 where Location = 'Hyderabad')
select * from Employees10 where EmpID any( select empid,salary from Employees10 where Salary > ( select Salary from Employees where Department ='hr')

