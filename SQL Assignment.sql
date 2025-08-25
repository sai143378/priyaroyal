create database december_batch  
drop database december_batch   


 Q1: -- create tables

create table departments(
department_id int primary key,
departmentname varchar(50) not null unique
)

create table students(
studentid int primary key,
name varchar(50) not null,
age int check(age>=17),
department_id int foreign key references departments(department_id)
)

create table courses(
courseid int primary key,
coursename varchar(50) not null,
department_id int foreign key references departments (department_id),
)


Q2:-- insert data 

insert into departments
(department_id,departmentname)
select 1, 'computerscience' UNION ALL 
select 2,'java'UNION ALL
select 3,'python' UNION ALL
select 4,'dataanlytics' UNION ALL
select 5,'devops'

 select* from departments
 
 insert into students
 (studentid,name,age,department_id)
 
 values(101,'rahul',21,1),
       (102,'sneha',19,5),
       (103,'arjun',22,2),
       (104,'priya',18,3),
       (105,'kiran',23,4);

       select * from students

       
insert into courses
(courseid,coursename,department_id)
values
(201,'DBMS',1),
(202,'thermodynamics',2),
(203,'circuits',3),
(204,'structures',4),
(205,'AI',1),
(206,'VLSI',5);

    select * from courses

   Q3: apply where & operational

   -- display all students whose age is greater tahn 20
   select * from students where age>20

   -- display all courses of the"computercscience" department
   select * from courses AS c,departments AS dep
   where c.department_id=dep.department_id AND dep.departmentname='computerscience'

   -- display students who belong to the "electronics" department
   select *  from students AS s,departments AS dep
   where s.department_id=dep.department_id AND dep.departmentname='python'
   
   -- display students whose age is between 18 and 22
   select * from students AS s
   where age between 18 AND 22
   
   
   Q4:  --joins
   -- inner join students with departments  (to show student names with their department names)
   select s.*,dep.departmentname from students AS s
   inner join departments AS dep on s.department_id=dep.department_id

   -- left join courses with departments  (to show all courses ,even if some departments does not exist)
   select c.*,dep.departmentname from courses AS c
   left join departments AS dep on c.department_id=dep.department_id
   
   -- right join students with courses (to show all courses , even if no student has enrolled in them )
   select s.*,c.coursename from students AS s
   right join courses AS c on c.courseid=s.department_id



