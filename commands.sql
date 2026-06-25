CREATE DATABASE COLLEGE;
USE COLLEGE;
CREATE TABLE students(
reg_no BIGINT PRIMARY KEY ,
name varchar(50),
dob  DATE,
course VARCHAR(50),
sgpa_secured FLOAT ,
specialization VARCHAR(50),
session YEAR NOT NULL
);

-- delete a column ;
ALTER TABLE students
DROP COLUMN session;


INSERT INTO students
(reg_no,name,dob,course,sgpa_secured,specialization)
values
(2301293060,"kishore chandra das",'2003-10-02',"b-tech",8.95,"ai"),
(2301293061,"kamol behera",'2004-02-04',"m-tech",8.95,"ml"),
(2301293062,"rupam yadav",'2002-12-03',"bsc computer science",8.95,"ds"),
(2301293063,"kunal pandey",'2003-12-06',"bca",8.95,"system design"),
(2301293064,"luise franklin",'2005-09-09',"mca",8.95,"dev ops");

SELECT * FROM students;

-- update(any column data change);
-- if we want change above student table in "name" columns data;
UPDATE students 
SET name="bailochan malik"
WHERE name="kishore chandra das";
-- To avoid 1193 error
SET SQL_SAFE_UPDATES=0;

-- delete the existing rows
DELETE FROM students
WHERE name="kamol behera";

