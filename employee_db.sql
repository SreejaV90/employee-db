create database employee;
use  employee;
create table departments (Department_ID INT PRIMARY KEY,Department_Name VARCHAR(100) NOT NULL);
create table location (location_id int primary key,location_name varchar(30));
create table employees (Employee_id int primary key,
Employee_name varchar(50),
Gender enum('Male', 'Female', 'Other') ,
AGE int,Hire_date DATE,
Designation varchar(100),
Department_id int,
Location_id int,
Salary decimal(10,2));
SELECT * FROM DEPARTMENTS;
SELECT * FROM LOCATION;
SELECT * FROM EMPLOYEES;

#TABLEALTERATION
ALTER TABLE Employees 
ADD COLUMN email VARCHAR(100) UNIQUE;
ALTER TABLE Employees 
MODIFY COLUMN Designation VARCHAR(200);
alter table	employees
drop column AGE;
alter table employees rename column	hire_date to date_of_joining;

#Table Renaming (RENAME)
Rename table departments	to 	Departments_Info;
Rename table location to Locations;
TRUNCATE TABLE Employees;
Drop table employees;
Drop database employee;

#Constraints :
DROP DATABASE IF EXISTS employee;

create DATABASE employee;
DROP DATABASE IF EXISTS employee;

#Database Recreation
create DATABASE employee;
use employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE);
    
CREATE TABLE Location (
    Location_ID INT PRIMARY KEY AUTO_INCREMENT,
    Location_Name VARCHAR(100) NOT NULL UNIQUE);
    
CREATE table employees (Employee_id int primary key AUTO_INCREMENT,
Employee_name varchar(50) NOT NULL,
Gender enum('M','F') NOT NULL ,
AGE int CHECK (AGE >= 18),
Hire_date DATE default(CURRENT_DATE) ,
Designation varchar(100),
Department_id int,
Location_id int,
CHECK (GENDER in ('M','F')),
FOREIGN KEY (department_id) REFERENCES  Departments(department_id),
 FOREIGN KEY (location_id) REFERENCES LOCATION (Location_ID));