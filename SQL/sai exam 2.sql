create database exam

CREATE TABLE Departmenta
(
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO Departmenta VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance'),
(40, 'Marketing'),
(50, 'Sales');

CREATE TABLE Employeesa 
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    Salary INT,
    City VARCHAR(50)
);

INSERT INTO Employeesa VALUES
(101, 'Rahul', 10, 45000, 'Hyderabad'),
(102, 'Priya', 20, 55000, 'Bangalore'),
(103, 'Kiran', 10, 35000, 'Hyderabad'),
(104, 'Sneha', 30, 60000, 'Chennai'),
(105, 'Arjun', 20, 40000, 'Mumbai'),
(106, 'Divya', 30, 50000, 'Chennai'),
(107, 'Ravi', 40, 30000, 'Hyderabad'),
(108, 'Anjali', 10, 70000, 'Bangalore'),
(109, 'Vijay', 20, 45000, 'Mumbai'),
(110, 'Meena', 40, 25000, 'Chennai');

select*
from departmenta
select*
from employeesa

--Q1. Display the employee names, salaries and cities of employees whose salary is greater than ₹40,000.
select Emp_Name,Salary,city
from Employeesa where salary > 40000

--Q2. Display all employees' details in descending order of salary.
select*
from Employeesa ORDER BY SALARY DESC

--Q3. Display the unique cities from the Employees table.
SELECT DISTINCT CITY
FROM Employeesa

--Q4. Display employees who belong to Hyderabad and have a salary greater than ₹30,000.
SELECT* FROM Employeesa WHERE CITY = 'Hyderabad' and Salary >30000

--Q5. Display the total number of employees, maximum salary, minimum salary, average salary and total salary paid.
select count(Emp_Id) as total_employees from Employeesa
select max(Salary) as total_employees from Employeesa
select min(Salary) as total_employees from Employeesa
select avg(Salary) as total_employees from Employeesa
select sum(Salary) as total_employees from Employeesa

--Q6. Display the department ID and total salary of employees for each department.
select Dept_id,sum(Salary) as Total_Salary from Employeesa group by Dept_ID

--Q7. Display department IDs where the average employee salary is greater than ₹40,000.
select avg(Salary) as Average_Salary, Dept_ID from Employeesa where Salary >40000
group by Dept_ID

select Dept_ID from Employeesa group by Dept_ID having avg(Salary) >40000


--Q8. Display employee names that start with the letter 'A' or contain the letter 'i'.
select Emp_Name from Employeesa where Emp_Name like 'a%' or Emp_Name like '%i%'

--Q9. Display employee name, salary and department name.
select e.emp_name,e.salary,d.dept_name
from Employeesa e
inner join Departmenta d on e.dept_id = d.dept_id


--Q10. Display all department names along with employee names working in them. Include departments that do not have any employees.
select d.dept_name,e.emp_name 
from Departmenta d
left join Employeesa e on d.Dept_ID=e.Dept_ID 


