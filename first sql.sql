CREATE DATABASE school;
USE school;
CREATE TABLE student(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL
);
INSERT INTO student values(5,"lochan",35); 
INSERT INTO student values(006,"lochan",36);
SELECT * FROM student;






CREATE DATABASE babies;
CREATE DATABASE IF NOT EXISTS babies;
USE babies;
CREATE TABLE babies_details(
id INT UNIQUE,
name VARCHAR(50),
DOB  DATE
);
INSERT INTO babies_details(id,name,DOB) values
(678,"bailochan",'2004-1-19'),
(698,"bailochan",'2008-1-17');
SELECT * FROM babies_details;


	#foreign key--
    
    CREATE DATABASE foreign_key ;
    USE foreign_key;
    
    CREATE TABLE foreignkey_use(
   customer_id INT  ,
   FOREIGN KEY (customer_id ) REFERENCES customer(id)
    );
    INSERT INTO foreignkey_use (id,emp_name,salary) VALUES 
    (001,"HELLO",2000),
    (002,"HELLO",2000),
   ( 009,"HELLO",2000);
    
    SELECT * FROM foreignkey_use;
    
    
    
