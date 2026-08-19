use sys;
select * from sys_config;
create database db;
use db;
create table employees(id int primary key,name varchar(25),salary float);
insert into employees(id,name,salary)
values(1,"Anisha",55000),
(2,"siniya",50000),(3,"Indrajith",35000),(4,"Sahad",45000);

select * from employees;
select name from employees;
select name,salary from employees;
select name,salary from employees
 where salary>=45000;
 update employees set name ="sreeja"
 where id=2;
 select *from employees;
 CREATE TABLE  customers(
    customerid INT AUTO_INCREMENT PRIMARY KEY,
    customername  VARCHAR(50) UNIQUE,
    email  VARCHAR(100) UNIQUE ) auto_increment=101;
    
    insert into customers(customername,email)
    values("siniya","sini321@gmail.com"),("Indrajith","Indrajith@gmail.com"),("Anit","Anitmathew@yahoo.com");
    select * from customers;
    
CREATE TABLE  orders(
    orderid INT AUTO_INCREMENT PRIMARY KEY,
    orderdate DATE NOT NULL,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customerid) );
    
    insert into orders(orderdate,customer_id)
    values("2020-07-12",101);