CREATE DATABASE  TCS;

USE TCS;
CREATE TABLE TCS_emp(
emp_id INT PRIMARY KEY ,
 name VARCHAR(50),
age INT NOT NULL,
salary INT,
role VARCHAR(50),
city  VARCHAR(50) 
);





INSERT INTO TCS_emp
(emp_id,name,age ,salary,role,city,joining_date)
VALUES
(121,"HARISH",32,50000,"data analytics","banglore",'2026-01-21'),
(102,"JUSTIN",32,60000,"data scientist","pune",'2025-04-12'),
(343,"MARKEY",25,90000,"fullstack devloper","bhubaneswar",'2025-06-17'),
(764,"NAIDU",27,150000,"backend devloper","hyderabad",'2024-02-24'),
(555,"ANADD",29,45000,"devops engineer","lahore",'2024-07-15'),
(546,"JUGDISH",32,36000,"blockchain engineer","banglore",'2023-12-30'),
(427,"SURESH",42,89000,"AI engineer","chenai",'2022-08-12'),
(218,"RITESH",30,93000,"sap","goa",'2022-09-22'),
(139,"OLYMED",35,57000,"data specialist","khadagpur",'2020-03-19'),
(320,"KISHORE",22,49000,"python devloper","srinagar",'2020-02-12'),
(131,"JAMU",32,76000,"java devloper","hariyanna",'2020-12-22'),
(112,"AMAR",24,61000,"cloud enginer","banglore",'2022-12-04');


SELECT *FROM TCS_emp;
SELECT DISTINCT city FROM TCS_emp;


SELECT * FROM TCS_emp
WHERE salary  >=70000 
LIMIT 3;

SELECT * FROM TCS_emp
 ORDER BY salary DESC;
 
 SELECT * FROM TCS_emp
 ORDER BY salary ASC;
 
SELECT SUM(salary) AS sum_of_total_salary
FROM TCS_emp
LIMIT 10;

SELECT city,COUNT(emp_id)
FROM TCS_emp
GROUP BY  city;

SELECT city,role ,MIN(salary)
FROM TCS_emp
GROUP BY city,role;
   

SELECT city,name,AVG(salary)
FROM TCS_emp
GROUP BY city,name
HAVING SUM(salary)<50000
ORDER BY salary ASC;