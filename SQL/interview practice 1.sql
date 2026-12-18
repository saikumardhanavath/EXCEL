CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Email VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Salary DECIMAL(10,2),
    Joining_Date DATE,
    City VARCHAR(50),
    Manager_ID INT,
    Employment_Status VARCHAR(20)
);

INSERT INTO Employees VALUES
(101,'Rahul Sharma','rahul@gmail.com','Male',25,'IT','Data Analyst',35000,'2023-01-15','Hyderabad',105,'Active'),
(102,'Priya Reddy','priya@gmail.com','Female',28,'HR','HR Executive',30000,'2022-06-10','Hyderabad',108,'Active'),
(103,'Arjun Kumar','arjun@gmail.com','Male',30,'Finance','Accountant',45000,'2021-03-20','Bangalore',109,'Active'),
(104,'Sneha Rao','sneha@gmail.com','Female',24,'IT','Software Developer',40000,'2024-02-12','Hyderabad',105,'Active'),
(105,'Vikram Singh','vikram@gmail.com','Male',35,'IT','IT Manager',75000,'2019-05-18','Hyderabad',NULL,'Active'),
(106,'Anjali Patel','anjali@gmail.com','Female',27,'Sales','Sales Executive',32000,'2022-08-25','Chennai',110,'Active'),
(107,'Kiran Reddy','kiran@gmail.com','Male',29,'Marketing','Marketing Analyst',38000,'2021-11-11','Hyderabad',111,'Resigned'),
(108,'Pooja Sharma','pooja@gmail.com','Female',38,'HR','HR Manager',65000,'2018-04-05','Bangalore',NULL,'Active'),
(109,'Suresh Kumar','suresh@gmail.com','Male',40,'Finance','Finance Manager',80000,'2017-09-15','Bangalore',NULL,'Active'),
(110,'Deepak Verma','deepak@gmail.com','Male',32,'Sales','Sales Manager',60000,'2020-07-22','Chennai',NULL,'Active'),
(111,'Meena Devi','meena@gmail.com','Female',33,'Marketing','Marketing Manager',62000,'2019-12-01','Hyderabad',NULL,'Active'),
(112,'Rohit Das','rohit@gmail.com','Male',26,'IT','SQL Developer',42000,'2023-07-10','Pune',105,'Active'),
(113,'Kavya Naidu','kavya@gmail.com','Female',29,'Finance','Financial Analyst',48000,'2022-01-19','Hyderabad',109,'Active'),
(114,'Amit Shah','amit@gmail.com','Male',23,'Sales','Sales Executive',28000,'2024-05-14','Mumbai',110,'Active'),
(115,'Divya Rani','divya@gmail.com','Female',31,'IT','Power BI Developer',50000,'2020-10-30','Pune',105,'Active'),
(116,'Manoj Rao','manoj@gmail.com','Male',27,'HR','HR Executive',29000,'2023-09-05','Chennai',108,'Resigned'),
(117,'Swathi Reddy','swathi@gmail.com','Female',25,'Marketing','SEO Analyst',33000,'2024-01-08','Hyderabad',111,'Active'),
(118,'Naveen Kumar','naveen@gmail.com','Male',34,'Finance','Accountant',46000,'2019-06-16','Mumbai',109,'Active'),
(119,'Lakshmi Devi','lakshmi@gmail.com','Female',36,'Sales','Sales Executive',35000,'2018-11-21','Bangalore',110,'Active'),
(120,'Varun Teja','varun@gmail.com','Male',28,'IT','Python Developer',55000,'2021-04-12','Hyderabad',105,'Active');
/*| No. | Practice Questions |
|---|---|
| 1 | Display all employees. |
| 2 | Display only Employee_Name and Salary. |
| 3 | Find employees whose salary is greater than 40,000. |
| 4 | Find employees working in the IT department. |
| 5 | Find employees whose age is between 25 and 30. |
| 6 | Display employees from Hyderabad. |
| 7 | Find employees who are resigned. |
| 8 | Display employees in descending salary order. |
| 9 | Find employees who joined after 2022. |
| 10 | Display the first 5 employee records. |*/
select* from Employees
SELECT employee_name,salary from Employees
select * from Employees where salary > 40000
select * from Employees where Department = 'IT'
select * from Employees where age between 25 and 30
select * from Employees where city = 'Hyderabad'
select * from Employees where Employment_Status = 'resigned'
select * from Employees order by Salary desc
select * from Employees where Joining_Date >= '2023-01-01'
select top 5 * from Employees 
/*	Find the total number of employees.
12	Calculate the average salary.
13	Find the maximum salary.
14	Find the minimum salary.
15	Calculate department-wise employee count.
16	Calculate department-wise average salary.
17	Find departments having more than 3 employees.
18	Find the second-highest salary.
19	Find the third-highest salary.
20	Find employees whose names start with 'S'.
21	Find employees whose names end with 'a'.
22	Find employees whose email contains 'gmail'.
23	Find employees earning between 30,000 and 50,000.
24	Find duplicate salaries.
25	Calculate total salary department-wise.*/

SELECT count(*)as total_emplotes_in_Company from Employees 
select avg(salary) as avegrage_saalry_Company from employees
select max(salary) as highest_paying_salaty from Employees
select min(salary) as highest_paying_salaty from Employees
select count(*)as totalemployees,Department from Employees group by Department
select avg(Salary)as average_salary,Department from Employees group by Department
select department,count(*) as total_emp from Employees group by Department having count(*) > 3
select top 3 (salary) as third_hihest from Employees order by salary desc
select max (salary) as third_highest_salary from ( 
                                 select distinct top 3 salary  from Employees order by salary desc
                                 ) as t
select* from Employees where Employee_Name like 's%'
select* from Employees where Employee_Name like '%a'
select Email from Employees where Email like '%gmail%'
select * from Employees where salary between 30000 and 50000SELECT Salary, COUNT(*) AS Duplicate_Count
select salary, count(*) as duplicate FROM Employees
GROUP BY Salary
HAVING COUNT(*) > 1;
select sum(salary) as toatl_salary, Department from Employees group by Department
select department,avg(salary) as average_salary from Employees group by Department having avg(salary) > 40000

/*Find employees earning more than the average salary.
Find employees earning less than the average salary.
Find the second-highest salary.
Find employees earning the highest salary.
Find employees working in the same department as Sai.
Find employees earning more than their department's average salary.*/

select *
from Employees
where Salary > (
select AVG(salary)
from Employees)

select * 
from Employees
where Salary<(
select avg(salary) from Employees)

select max(salary) as second_Highest_salary
from Employees where salary <(
select max(salary) from Employees)

SELECT Salary
FROM (
    SELECT Salary,DENSE_RANK() OVER (ORDER BY Salary DESC) AS Rnk
    FROM Employees
) AS T
WHERE Rnk = 4;

select salary from ( select salary,DENSE_RANK() over(order by salary desc) as rnk from Employees) as t
select salary from ( select salary,RANK() over(order by salary desc) as rnk from Employees) as t 
select salary from ( select salary,row_number() over(order by salary desc) as rnk from Employees) as t


select *
from Employees 
where Department =( select Department from Employees where Employee_Name = 'sai')

--Find employees earning more than their department's average salary.*/
--- corelated subquery
select *
from Employees e1 where Salary > ( 
select avg(salary) from Employees e2 where e2.Department=e1.Department);

--alternate is self join
SELECT E1.Employee_Name,
       E1.Department,
       E1.Salary,
       e1.employee_id
FROM Employees E1
JOIN Employees E2
ON E1.Department = E2.Department
GROUP BY E1.Employee_Name,
         E1.Department,
         E1.Salary,
         e1.Employee_ID
HAVING E1.Salary > AVG(E2.Salary);
---another is windows function
SELECT *
FROM (
    SELECT *,
           AVG(Salary) OVER (
               PARTITION BY Department
           ) AS Dept_Avg
    FROM Employees
) AS T
WHERE Salary > Dept_Avg;

/*Find the top 3 highest-paid employees in each department.
18	Find duplicate salaries using window functions.*/

select department,salary,
ROW_NUMBER() over(order by salary DESC) as rn from employees;
select department,salary,
rank() over(order by salary DESC) as rn from employees;
select department,salary,
dense_rank() over(order by salary DESC) as rn from employees;