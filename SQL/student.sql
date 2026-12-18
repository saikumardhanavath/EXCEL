CREATE DATABASE students
CREATE TABLE data (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(30),
    Course VARCHAR(30),
    Fees INT,
    Marks INT,
    Email VARCHAR(100)
);
INSERT INTO data VALUES
(1,'Rahul',22,'Male','Hyderabad','Data Analytics',25000,85,'rahul@gmail.com'),
(2,'Priya',21,'Female','Warangal','Python',20000,90,'priya@gmail.com'),
(3,'Arjun',23,'Male','Nalgonda','Data Analytics',25000,78,'arjun@gmail.com'),
(4,'Sneha',22,'Female','Hyderabad','SQL',15000,92,'sneha@gmail.com'),
(5,'Kiran',24,'Male','Karimnagar','Power BI',18000,65,'kiran@gmail.com'),
(6,'Divya',21,'Female','Warangal','Data Analytics',25000,88,'divya@gmail.com'),
(7,'Ramesh',25,'Male','Nalgonda','Python',20000,55,'ramesh@gmail.com'),
(8,'Pooja',22,'Female','Hyderabad','SQL',15000,75,'pooja@gmail.com'),
(9,'Suresh',23,'Male','Khammam','Power BI',18000,82,'suresh@gmail.com'),
(10,'Anjali',20,'Female','Warangal','Data Analytics',25000,95,'anjali@gmail.com'),
(11,'Vijay',26,'Male','Hyderabad','Python',20000,45,'vijay@gmail.com'),
(12,'Meena',22,'Female','Nalgonda','SQL',15000,89,'meena@gmail.com'),
(13,'Rohit',24,'Male','Karimnagar','Power BI',18000,72,'rohit@gmail.com'),
(14,'Kavya',21,'Female','Hyderabad','Data Analytics',25000,91,'kavya@gmail.com'),
(15,'Mahesh',23,'Male','Warangal','Python',20000,60,'mahesh@gmail.com'),
(16,'Swathi',22,'Female','Khammam','SQL',15000,84,'swathi@gmail.com'),
(17,'Naveen',25,'Male','Nalgonda','Power BI',18000,77,'naveen@gmail.com'),
(18,'Lakshmi',20,'Female','Hyderabad','Data Analytics',25000,93,'lakshmi@gmail.com'),
(19,'Praveen',24,'Male','Karimnagar','SQL',15000,68,'praveen@gmail.com'),
(20,'Harika',22,'Female','Warangal','Python',20000,87,'harika@gmail.com'),
(21,'Sai',23,'Male','Hyderabad','Power BI',18000,80,'sai@gmail.com'),
(22,'Manasa',21,'Female','Khammam','Data Analytics',25000,96,'manasa@gmail.com'),
(23,'Ajay',26,'Male','Nalgonda','SQL',15000,58,'ajay@gmail.com'),
(24,'Keerthi',22,'Female','Karimnagar','Power BI',18000,86,'keerthi@gmail.com'),
(25,'Tarun',24,'Male','Hyderabad','Python',20000,73,'tarun@gmail.com');

select *
from data

alter table data add result varchar(20) --to add col to existing table
alter table data drop column result
alter table data drop column result

delete from data


