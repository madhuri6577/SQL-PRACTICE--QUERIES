CREATE TABLE departments (
    dept_id INT,
    dept_name VARCHAR(30)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Marketing');

CREATE TABLE employee (
    emp_id INT,
    emp_name VARCHAR(30),
    dept_id INT,
    salary INT,
    city VARCHAR(20)
);

INSERT INTO employee VALUES
(101,'Rahul',1,60000,'Pune'),
(102,'Priya',2,45000,'Mumbai'),
(103,'Amit',1,70000,'Pune'),
(104,'Neha',3,55000,'Delhi'),
(105,'Rohan',4,50000,'Mumbai'),
(106,'Sneha',1,65000,'Pune'),
(107,'Karan',2,48000,'Delhi'),
(108,'Pooja',4,52000,'Mumbai');

CREATE TABLE projects (
    project_id INT,
    emp_id INT,
    project_name VARCHAR(50),
    project_cost INT
);

INSERT INTO projects VALUES
(1,101,'Inventory System',100000),
(2,103,'E-Commerce App',200000),
(3,104,'Payroll System',120000),
(4,106,'CRM System',180000),
(5,105,'Marketing Campaign',90000),
(6,108,'SEO Optimization',70000),
(7,101,'Mobile App',150000);

-- Display all employees.
select * from employee;

-- Show employee name and salary.
select emp_name , salary from employee;

-- Find employees earning more than 55000.
select * from employee
where salary > 55000;

-- Find employees from Pune.
select * from employee
where city = 'Pune';

-- Find employees whose names start with 'P'.
select * from employee
where emp_name like 'P%';

-- Sort employees by salary descending.
SELECT * FROM EMPLOYEE
ORDER BY SALARY DESC ;

-- Display unique cities.
select distinct city from employee;

-- Count total employees.
select count(*) from employee;

-- Find employees whose salary is between 50000 and 65000.
select * from employee
where salary between 50000 and 65000;

-- Find the highest-paid employee.
SELECT * FROM EMPLOYEE
ORDER BY SALARY DESC
limit 1;

-- ### Questions 11–20 (Aggregates)

-- Count employees in each city.
select count(*),city from employee
group by city;

-- Find average salary department-wise.
select avg(salary),dept_id from employee
group by dept_id;
--if what to show with name 
select avg(e.salary) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name;

-- Find highest salary in each department.
select max(salary),dept_id from employee
group by dept_id;
--if what to show with name 
select max(e.salary) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name;

-- Find lowest salary in each department.
select min(e.salary) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name;


-- Find total salary paid department-wise.
select sum(e.salary) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name;


-- Show departments having more than 2 employees.
select count(e.emp_id) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name
having count(e.emp_id) > 2;

-- Show cities where average salary is greater than 55000.
select avg(salary) , city from employee
group by city
having avg(salary) > 55000;

-- Count employees earning more than 50000.
select count(*) from employee
where salary > 50000;

-- Find difference between highest and lowest salary.
select max(salary) - min(salary) from employee;

-- Find total number of departments.
select count(distinct dept_name) from departments;

-- Questions 21–30 (Joins)

-- Show employee name and department name.
select e.emp_name , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id;

-- Show employee name, department name and salary.
select e.emp_name , d.dept_name , e.salary
from employee e
join departments d
on e.dept_id = d.dept_id;

-- Find employees working in IT department.
select e.emp_id, e.emp_name ,d.dept_id, d.dept_name , e.salary 
from employee e
join departments d
on e.dept_id = d.dept_id
where dept_name = 'IT';

-- Count employees in each department.
select count(e.emp_id) , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by d.dept_name;

-- Find total salary department-wise using join.
select sum(e.salary) , d.dept_id , d.dept_name
from employee e
join departments d
on e.dept_id = d.dept_id
group by  d.dept_id , d.dept_name;

-- Show employee name and project name.
select e.emp_name , p.project_name
from employee e 
 join projects p
on e.emp_id = p.emp_id;

-- Show project name and employee salary.
select e.emp_name , e.salary , p.project_name
from employee e 
 join projects p
on e.emp_id = p.emp_id;

-- Find employees who have projects assigned.
select e.emp_name , p.project_name
from employee e 
 join projects p
on e.emp_id = p.emp_id;

-- Count projects assigned to each employee.
select count(p.project_name) ,e.emp_id
from employee e 
join projects p
on e.emp_id = p.emp_id
group by e.emp_id;

-- Find total project cost handled by each employee.
select sum(project_cost) ,e.emp_id , e.emp_name
from employee e 
join projects p
on e.emp_id = p.emp_id
group by e.emp_id,e.emp_name;


-- Questions 31–40 (Window Functions)
-- Assign row numbers based on salary descending.
select * ,
      row_number () over(order by salary desc) from employee;

-- Rank employees by salary.
select * ,
      rank () over(order by salary desc) from employee;

-- Dense rank employees by salary.
select * ,
      dense_rank () over(order by salary desc) from employee;

-- Find second highest-paid employee.
select * from
(select * ,
      dense_rank () over(order by salary desc) as ranking
	     from employee)
where ranking = 2;

-- Find top 3 highest-paid employees.
select * from
(select * ,
      dense_rank () over(order by salary desc) as ranking
	     from employee)
where ranking <= 3;

-- Assign row numbers department-wise.
select * ,
      row_number () over(partition by dept_id order by salary desc) from employee;

-- Rank employees department-wise.
select * ,
      rank () over(partition by dept_id order by salary desc) from employee;
	  
-- Find highest-paid employee in each department.
select * from
(select * ,
      dense_rank () over(partition by dept_id order by salary desc) as ranking
	     from employee)
where ranking = 1;

-- Find second highest-paid employee in each department.
select * from
(select * ,
      dense_rank () over(partition by dept_id order by salary desc) as ranking
	     from employee)
where ranking = 2;
-- Find top 2 highest-paid employees in each department.
select * from
(select * ,
      dense_rank () over(partition by dept_id order by salary desc) as ranking
	     from employee)
where ranking <= 2;