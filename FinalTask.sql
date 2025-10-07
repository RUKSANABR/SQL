create database companydbset;

use companydbset;

create table department (DeptId int primary key auto_increment, DeptName varchar(50) unique);

create table employee (EmpId int primary key auto_increment,EmpName varchar(50),Salary decimal(10,2), DeptId int, foreign key(DeptId) references department(DeptId));

insert into department (DeptName) values ("HR"),("IT"),("Finance"),("Marketing"),("Sales");

insert into employee (EmpName,Salary,DeptId) values ("Joel",60000,1),("Steffy",68000,2),("Aparna",54000,3),("Hanna",524000,"3"),("Sandra",120000,4),("Ajmal",23000,2),("Aneez",36000,5),("Sana",89000,1),("Samara",43000,4),("Ishana",12000,5);

insert into employee (EmpName,Salary,DeptId) values ("Febin",62000,2);

select * from employee;

select * from department;

update employee set Salary = 90000 where EmpId = 6;

delete from employee where EmpId =3;

select * from employee where DeptId =2;

select * from employee where Salary >50000;

select * from employee where EmpName like 'A%';

select EmpName,Salary from employee order by Salary desc limit 3;

select DeptId, count(*) as EmployeeCount from employee group by DeptId;

select DeptId, avg(Salary) as EmployeeSalary from employee group by DeptId;

select DeptId ,count(*) as EmpCount from employee group by DeptId having count(*) >2;

select e.EmpName, e.Salary, d. DeptName from employee e join department d on e.DeptId = d.DeptId;

select e.EmpName,d.DeptName from department d left join employee e on d.DeptId = e.DeptId;

select EmpName,Salary from employee where Salary >( select avg(Salary) from employee);

select EmpName ,DeptId from employee  where DeptId = 1 union select EmpName ,DeptId from employee  where DeptId = 2;

select EmpName from employee where DeptId =1 and  EmpName in (select EmpName from employee where DeptID = 2);

create index SalaryIndex on employee(Salary);

show index from employee;

create view SalaryView as select EmpName,Salary,DeptId from employee where salary >60000;

select EmpName,Salary,DeptId from SalaryView;

DELIMITER //
create procedure EmployeesByDept( in dept int)
BEGIN select EmpName ,Salary from employee where DeptId = dept;
END;
//
DELIMITER ;

call EmployeesByDept(2);

delimiter //
create function GetYearlySalary (sal decimal(10,2))
returns decimal(10,2)
deterministic
begin
return sal * 12;
end;
//
delimiter ;

select GetYearlySalary(200);

start transaction;
update employee set Salary = Salary - 500 where EmpId =4;
update employee set Salary = Salary + 5000 where EmpId =7;
commit;
rollback;

select EmpId, EmpName, Salary from employee where EmpId = 4;

select EmpId, EmpName, Salary from employee where EmpId = 7;

select EmpName, Salary, row_number() over (order by Salary desc) as SalaryRank from employee;

create table SalaryLog (LogId int auto_increment primary key,EmpId int,OldSalary decimal(10,2),NewSalary decimal(10,2),ChangedAt timestamp default current_timestamp);

delimiter //
create trigger LogSalary after update on employee for each row 
begin
if old.Salary <> new.Salary then insert into SalaryLog(EmpId, OldSalary, NewSalary)
VALUES (NEW.EmpId, OLD.Salary, NEW.Salary);
end if;
end;
//
delimiter ;

update Employee set Salary = Salary + 5000 where EmpId = 1;
 
select * from SalaryLog;