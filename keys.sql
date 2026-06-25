-- KEYS
-- PRIMARY KEY
-- it is always have unique id of column ,it is never null value.


-- FOREIGN KEYS
-- it is a column of set of column in a table that refers to the primary key ,its have multiple id,null values.

CREATE DATABASE LAPTOPS;
USE LAPTOPS;

CREATE TABLE window_laptop (
laptop_name VARCHAR(50),
operating_system varchar(50),
free_equipment BOOLEAN,
win_mod_no INT PRIMARY KEY
);


INSERT INTO window_laptop 
(laptop_name, operating_system, free_equipment, win_mod_no)
VALUES
('HP', 'windows', 0, 230),
('ASUS', 'windows', 0, 235),
('LENOVO', 'windows', 1, 239);


SELECT * FROM window_laptop ;
 
CREATE TABLE mac_laptop (
    modelno INT PRIMARY KEY,
    operating_system VARCHAR(50),
    free_equipment BOOLEAN,
    win_mode_no INT ,
    FOREIGN KEY (win_mode_no) REFERENCES window_laptop(win_mod_no)
    ON UPDATE CASCADE -- IN future if UPDATE any data in primary table then it will  update at child table by UPDATE CASCADE .
    ON DELETE CASCADE  -- IN future if DLETE any data in primary table then it will  update at child table by DELETE CASCADE.
);
INSERT INTO mac_laptop( modelno, operating_system,  free_equipment, win_mode_no)
VALUES
(287,"macOS",1,230),
(235,"macOS",1,235),
(122,"macOS",0,239);

SELECT * FROM mac_laptop;

