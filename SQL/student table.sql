create database STUDENT
CREATE TABLE Students
(
    Student_ID INT,
    Student_Name VARCHAR(50),
    Gender VARCHAR(10),
    Course VARCHAR(30),
    City VARCHAR(30),
    Phone VARCHAR(15),
    Email VARCHAR(100),
    Marks DECIMAL(6,2),
    Fees DECIMAL(10,2),
    Discount DECIMAL(5,2)
);

INSERT INTO Students VALUES
(1, '  Rahul  ', 'Male', 'SQL', 'Hyderabad', '9876543210', 'RAHUL@GMAIL.COM', 85.567, 25000, 10),
(2, 'Sneha', 'Female', 'Excel', 'Chennai', NULL, 'sneha@gmail.com', 92.456, 30000, 5),
(3, '  Kiran', 'Male', 'Power BI', 'Bangalore', '9876501234', NULL, 76.789, 28000, NULL),
(4, 'Priya  ', 'Female', 'SQL', 'Hyderabad', '9876512345', 'PRIYA@GMAIL.COM', 88.999, 35000, 15),
(5, 'Arjun', 'Male', 'Python', 'Mumbai', NULL, 'arjun@gmail.com', 67.345, 22000, 0),
(6, 'Divya', 'Female', 'Excel', NULL, '9876523456', 'DIVYA@GMAIL.COM', 95.678, 32000, 10),
(7, '  Manoj  ', 'Male', 'Power BI', 'Chennai', '9876534567', NULL, 72.456, 27000, 5),
(8, 'Anjali', 'Female', 'Python', 'Hyderabad', NULL, 'anjali@gmail.com', 89.567, 40000, NULL),
(9, 'Vijay', 'Male', 'SQL', 'Mumbai', '9876545678', 'VIJAY@GMAIL.COM', 81.234, 26000, 20),
(10, 'Swathi', 'Female', 'Power BI', 'Bangalore', '9876556789', NULL, 91.789, 38000, 10);


select min(Fees) as Min_FEE,Course
from Students
group by Course

select AVG(Fees) as Avg_FEE,City
from Students
group by City

select* from Student