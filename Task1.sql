create database CompanyDB;
use CompanyDB;

CREATE table departments( id int primary key , DeptName varchar(50) unique not null);

create table Employees ( EmpId int primary key, EmpName varchar(100) not null, id int, Salary decimal(10,2) check (Salary > 0), foreign key (id) references departments (id));

insert into departments values( 101, "IT"),(102,"Finanace"),(103,"HR");

insert into Employees values(1001,"Ruksana",101,12000),(1002,"Joel",102,15000),(1003,"Steffy",103,18000);

Select * from employees;

select * from departments;

update employees set salary=20000 where EmpId = 1003;

delete from employees where EmpId = 1002;

alter table employees add email varchar(100);

drop table employees;

create table Employees ( EmpId int primary key, EmpName varchar(100) not null, id int, Salary decimal(10,2) check (Salary > 0),email varchar(100), foreign key (id) references departments (id));


insert into Employees values(1004,"Appu",101,22000,'appu@gmail.com'),(1005,"Hanna",102,25000,'hanna@gmail.com'),(1006,"hana",103,26000,'hana@gmail.com');

select * from employees where salary > 25000;

select * from employees order by EmpName;

insert into Employees values(1007,"Appu",101,23000,'aparna@gmail.com');

select distinct EmpName from employees;

insert into Employees values(1008,"Joel",103,27000,'joel@gmail.com');

select * from employees where EmpName like 'j%';

SELECT * from employees limit 3;

select * from employees;

select * from employees where salary in(22000,40000);

select * from employees where salary between 22000 and 25000;

select count(*) from employees where salary >25000;

select sum(salary) from employees;

select avg(salary) from employees;

select min(salary) from employees;

select max(salary) from employees;

select  id ,count(empname) from employees group by id;

select id, count(*) as empcount from employees group by id having count(*)> 2;

select * from employees;

select * from employees inner join departments using(id);

SELECT e.empname,e.salary,d.deptname FROM employees e left join departments d using(id);

SELECT e.empname,d.deptname FROM employees e right join departments d using(id);

CREATE table manager( Mid int primary key , M_name varchar(50));

insert into manager values(1,"John"),(2,"Amal");

ALTER TABLE Employees ADD manager_id int;

update employees set manager_id=1003 where empid=1004;

update employees set manager_id=1004 where empid=1005;

select e.empname as EMPLOYEENAME , m.empname as managername from employees e inner join employees m on e.manager_id=m.empid;

create table customer( cid int primary key, cname varchar(50),city varchar(50));

create table supplier( sid int primary key, sname varchar(50),city varchar(50));

insert into  customer values(1,"ruksana","tvm");

insert into  customer values(2,"amala","kochi");

insert into  customer values(3,"jincy","kollam");

insert into  customer values(4,"jesi","tvm");

insert into  customer values(5,"amal","trissur");

select * from customer;

insert into  supplier values(1,"joel","kazhakkuttom");

insert into  supplier values(2,"steffy","veli");

insert into  supplier values(3,"appu","mangalapuram");

insert into  supplier values(4,"ajmal","chala");

insert into  supplier values(5,"malu","tvm");
select * from supplier;

select * from customer union select * from supplier;

select city from supplier intersect select city from customer;

select city from supplier except select city from customer;


create index custindex on customer(cname);

show index from customer;

explain select * from customer where name ="Ruksana";

create index custnameindex on customer(cname,city);

show index from customer;

create view all_views as select cname,city from customer;

select * from all_views;

create view filter_views as select cname,city from customer where city="tvm";

select * from filter_views;


DELIMITER $$

CREATE PROCEDURE AddCustomer (
    IN p_id int,
    IN p_name VARCHAR(50),
    IN p_city VARCHAR(50)
)
BEGIN
    INSERT INTO customer (cid,cname, city)
    VALUES (p_id,p_name, p_city);
END $$

DELIMITER ;

call AddCustomer (6,"rohit","banglore");

select * from customer;


DELIMITER $$

CREATE FUNCTION GetYearlySalary (
    monthly DECIMAL(10,2)
) RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN monthly * 12;
END $$

DELIMITER ;


DELIMITER $$

CREATE FUNCTION GetYearlySalary (
    monthly DECIMAL(10,2)
) RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN monthly * 12;
END $$

DELIMITER ;

select GetYearlySalary(12000);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_name VARCHAR(50),
    balance DECIMAL(10,2)
);

INSERT INTO accounts (account_name, balance) VALUES
('Alice', 1000.00),
('Bob', 500.00);

update accounts set account_name="Ruksana" where account_id=1;

update accounts set account_name ="Joel" where account_id=2;

select * from accounts;

DELIMITER $$

CREATE PROCEDURE TransferMoneySimple(
    IN from_acc INT,
    IN to_acc INT,
    IN amount DECIMAL(10,2)
)
BEGIN
    START TRANSACTION;

    -- Deduct amount from sender
    UPDATE accounts
    SET balance = balance - amount
    WHERE account_id = from_acc
      AND balance >= amount;  -- ensures enough funds

    -- Check if deduction succeeded
    IF ROW_COUNT() = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient funds';
    ELSE
        -- Add amount to receiver
        UPDATE accounts
        SET balance = balance + amount
        WHERE account_id = to_acc;

        COMMIT;
    END IF;
END $$

DELIMITER ;

CALL TransferMoneySimple(1, 2, 300.00);


select * from accounts;

CREATE TABLE EmployeeManager (
  EmpID INT,
  EmpName VARCHAR(100),
  Manager1 VARCHAR(100),
  Manager2 VARCHAR(100)
);

INSERT INTO EmployeeManager VALUES (201, 'Ravi', 'Arun', 'Kiran');
INSERT INTO EmployeeManager VALUES (202, 'Meera', 'Arun', NULL);

CREATE TABLE EmployeeManager1NF (
  EmpID INT,
  EmpName VARCHAR(100),
  Manager VARCHAR(100)
);

INSERT INTO EmployeeManager1NF VALUES (201, 'Ravi', 'Arun');
INSERT INTO EmployeeManager1NF VALUES (201, 'Ravi', 'Kiran');
INSERT INTO EmployeeManager1NF VALUES (202, 'Meera', 'Arun');


CREATE TABLE Employee (
  EmpID INT PRIMARY KEY,
  EmpName VARCHAR(100)
);

CREATE TABLE EmpManager (
  EmpID INT,
  Manager VARCHAR(100),
  PRIMARY KEY (EmpID, Manager)
);


INSERT INTO Employee VALUES (201, 'Ravi');
INSERT INTO Employee VALUES (202, 'Meera');

INSERT INTO EmpManager VALUES (201, 'Arun');
INSERT INTO EmpManager VALUES (201, 'Kiran');
INSERT INTO EmpManager VALUES (202, 'Arun');

CREATE TABLE Manager (
  ManagerID INT PRIMARY KEY,
  ManagerName VARCHAR(100)
);

CREATE TABLE EmpManager3NF (
  EmpID INT,
  ManagerID INT,
  PRIMARY KEY (EmpID, ManagerID)
);

INSERT INTO Manager VALUES (301, 'Arun');
INSERT INTO Manager VALUES (302, 'Kiran');

INSERT INTO EmpManager3NF VALUES (201, 301);
INSERT INTO EmpManager3NF VALUES (201, 302);
INSERT INTO EmpManager3NF VALUES (202, 301);
