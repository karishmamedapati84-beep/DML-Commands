desc student;
Insert into student values('24CSE144','Karishma','F',7205005999,95500,'21-apr-2007');
select * from student;


Insert into student(Name,Rollno,Gender) values('Priya','24CSE143','F');
select * from student;

-----------------------Task-----------------------
drop table TCS_Employee;
CREATE TABLE TCS_Employee(
                     ID int primary key,
                     NAME varchar(20),
                     DEPARTMENT varchar(30),
                     SALARY int,
                     Gender varchar(10),
                     AGE int,
                     CITY varchar(20)
);
desc TCS_Employee;
Insert into TCS_Employee values
(1001,'John','IT',35000,'Male',25,'London'),
(1002,'Smith','HR',45000,'Female',27,'Mumbai'),
(1003,'James','Finanace',50000,'Male',28,'Delhi'),
(1004,'Mike','Finanace',50000,'Male',28,'London'),
(1005,'Linda','HR',75000,'Female',26,'Mumbai'),
(1006,'Anurag','IT',35000,'Male',25,'London'),
(1007,'Priyanka','HR',45000,'Female',27,'Mumbai'),
(1008,'Sambit','IT',50000,'Male',28,'London'),
(1009,'Pranay','IT',50000,'Male',28,'London'),
(1010,'Hina','HR',75000,'Female',26,'Mumbai');

alter table TCS_Employee add COMMISSION number(10,0);
Insert into TCS_Employee(ID,NAME,DEPARTMENT,SALARY,GENDER)values
(1011,'Rakesh','Marketing',80000,'Male');
select * from TCS_EMPLOYEE;

COMMIT;

update TCS_Employee set SALARY=80000 where NAME='Mike';
update TCS_Employee set CITY='Rayagada' where AGE>25 and SALARY=50000;
update TCS_Employee set DEPARTMENT='Marketing',SALARY=80000 where CITY='London';
update TCS_Employee set COMMISSION=0.5*SALARY where DEPARTMENT='HR';
update TCS_Employee set COMMISSION=0.3*SALARY where COMMISSION is null;
update TCS_Employee set COMMISSION=null where SALARY>=80000;

delete from TCS_Employee where id=1010;
select ID EMP_ID,NAME ENAME,SALARY from TCS_Employee;
select ID as EMP_ID,NAME as ENAME,SALARY from TCS_Employee;
select ID as "EMP ID",NAME as ENAME,SALARY from TCS_Employee;

drop table LG_EMPLOYEE;
create table LG_Employee as select * from TCS_Employee;
select * from LG_Employee;

drop table SAMSUNG_EMPLOYEE;
CREATE TABLE SAMSUNG_Employee(
                     ID int primary key,
                     NAME varchar(20),
                     DEPARTMENT varchar(30),
                     SALARY int,
                     Gender varchar(10),
                     AGE int,
                     CITY varchar(20),
                     COMMISSION int
);
Insert into SAMSUNG_Employee select * from TCS_Employee;
select * from LG_Employee;

drop table WIPRO_EMPLOYEE;
create table WIPRO_Employee as select * from TCS_Employee where 1=0;
select * from WIPRO_Employee;

Insert into TCS_Employee values(1011,'Kumar','IT',55000,'Male',27,'London',2500);
Insert into TCS_Employee values(1012,'Santosh','HR',70000,'Female',29,'Mumbai',5700);

MERGE into LG_Employee L using TCS_Employee T on(L.ID=T.ID)
when matched then
update set L.NAME=T.NAME,L.DEPARTMENT=T.DEPARTMENT,L.SALARY=T.SALARY,L.Gender=T.Gender,L.AGE=T.AGE,L.CITY=T.CITY,L.COMMISSION=T.COMMISSION
when not matched then
insert(L.ID,L.NAME,L.DEPARTMENT,L.SALARY,L.Gender,L.AGE,L.CITY,L.COMMISSION) values(T.ID,T.NAME,T.DEPARTMENT,T.SALARY,T.Gender,T.AGE,T.CITY,T.COMMISSION);
Select * from LG_Employee;
commit;
