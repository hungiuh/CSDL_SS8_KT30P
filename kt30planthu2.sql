create database CompanyDB;
use CompanyDB;

create table Department (
dept_id int primary key auto_increment,
dept_name varchar(100) not null,
location varchar(100)

);

create table Employee (
emp_id int primary key auto_increment,
emp_name varchar(100)  not null,
gender int default(1),
birth_date date,
salary decimal(10,2),
dept_id int,
foreign key (dept_id) REFERENCES Department (dept_id)


);

create table Project (
project_id int primary key,
project_name varchar(100) not null,
emp_id int,
foreign key (emp_id) references Employee(emp_id),
start_date date default(CURRENT_DATE)  ,
end_date date

);
alter table Employee
add email varchar(100) unique;

alter table Project
modify project_name VARCHAR(200) NOT NULL;

alter table Project
modify end_date date check(end_date >= start_date);

ALTER TABLE Project 
ADD CONSTRAINT chk_project_dates 
CHECK (end_date >= start_date);


insert into Department(dept_name, location)
values
	('IT','Ha Noi'),
    ('HR','HCM'),
    ('Marketing', 'Da Nang');
    
insert into Employee(emp_name,gender,birth_date,salary,dept_id,email)
values
('Nguyen Van A',1,'1990-01-15',1500,1,'a@gmail.com'),
('Nguyen Van B',0,'1995-05-20',1200,1,'b@gmail.com'),
('Nguyen Van C',1,'1988-10-10',2000,2,'c@gmail.com'),
('Nguyen Van D',0,'1992-12-05',1800,3,'d@gmail.com');

insert into Project(project_id,project_name, emp_id, start_date, end_date)
VALUES
(101,'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102,'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103,'Marketing Campaign', 4, '2024-03-01', NULL);

update Employee
set salary = salary + 200 where  dept_id = 1;


SET SQL_SAFE_UPDATES = 0;
update Project
set  end_date='2024-12-31'
where  end_date is null;

SET SQL_SAFE_UPDATES = 0;
delete from Project where start_date < '2024-02-01';

SELECT 
    emp_name,
    email,
    CASE 
        WHEN gender = 1 THEN 'Nam'
        WHEN gender = 0 THEN 'Nữ'
    END AS gender_name
FROM Employee;

SELECT 
    UPPER(emp_name) AS emp_name_upper,
    TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS age
FROM Employee;
-- luong cao
SELECT *
FROM Employee
ORDER BY salary DESC
LIMIT 2;


