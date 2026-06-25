drop table if exists employees;

create table employees(
             emp_id int ,
			 emp_name varchar(50),
			 department varchar(10),
			 salary numeric(10,2),
			 city varchar(20)
);
select * from employees;

insert into employees(emp_id,emp_name,department,salary,city) values
            (101,'RAHUL','IT',50000,'PUNE'),
			(102,'PRIYA','HR',40000,'MUMBAI'),
			(103,'AMIT','IT',60000,'PUNE'),
			(104,'NEHA','FINANACE',55000,'DELHI');
--1
SELECT * FROM EMPLOYEES;

--2
SELECT EMP_NAME,SALARY FROM EMPLOYEES;
--3
SELECT EMP_NAME , SALARY FROM EMPLOYEES
WHERE SALARY > 50000;
--4
SELECT EMP_NAME , DEPARTMENT FROM EMPLOYEES
WHERE DEPARTMENT = 'IT';
--5
SELECT EMP_NAME , CITY FROM EMPLOYEES
WHERE CITY = 'PUNE';
--6
SELECT EMP_NAME , SALARY FROM EMPLOYEES
WHERE SALARY  BETWEEN 40000 AND 60000;
--7
SELECT EMP_NAME , SALARY FROM EMPLOYEES
ORDER BY SALARY DESC;
--8
SELECT DISTINCT DEPARTMENT FROM EMPLOYEES;
--9
SELECT EMP_NAME FROM EMPLOYEES
WHERE EMP_NAME LIKE 'P%';
--10
SELECT COUNT(EMP_ID) FROM EMPLOYEES;
--11
SELECT MAX(SALARY) FROM EMPLOYEES;
--12
SELECT MIN(SALARY) FROM EMPLOYEES;
--13
SELECT AVG(SALARY) FROM EMPLOYEES;
--14
SELECT SUM(SALARY) FROM EMPLOYEES;
--15
SELECT DEPARTMENT , COUNT(EMP_ID) 
FROM EMPLOYEES
GROUP BY DEPARTMENT;
--16
SELECT DEPARTMENT , COUNT(EMP_ID) 
FROM EMPLOYEES
GROUP BY DEPARTMENT
HAVING COUNT(EMP_ID) > 1 ;
--17
SELECT DEPARTMENT , AVG(SALARY) 
FROM EMPLOYEES
GROUP BY DEPARTMENT;
 --JOINS 
DROP TABLE IF EXISTS CUSTOMERS ;
CREATE TABLE CUSTOMERS(
       CUSTOMER_ID INT ,
	   CUSTOMER_NAME VARCHAR(10)
);

INSERT INTO CUSTOMERS(CUSTOMER_ID , CUSTOMER_NAME) VALUES
            (1,'A'),
			(2,'B'),
			(3,'C');

DROP TABLE IF EXISTS ORDERS ;
CREATE TABLE ORDERS(
       ORDER_ID INT,
       CUSTOMER_ID INT ,
	   AMOUNT INT
);

INSERT INTO ORDERS(ORDER_ID,CUSTOMER_ID , AMOUNT) VALUES
            (101,1,500),
			(102,2,700),
			(103,1,900);
--18
SELECT C.CUSTOMER_NAME , O.AMOUNT
FROM CUSTOMERS C
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID;
--19
SELECT C.CUSTOMER_NAME ,O.ORDER_ID
FROM CUSTOMERS C
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID;
--20
SELECT C.CUSTOMER_NAME
FROM CUSTOMERS C
LEFT JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE O.CUSTOMER_ID IS NULL;
--21
SELECT O.CUSTOMER_ID, SUM(O.AMOUNT) 
FROM CUSTOMERS C
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY O.CUSTOMER_ID ;
--26
SELECT EMP_NAME , SALARY,
       ROW_NUMBER() OVER(ORDER BY SALARY)
FROM EMPLOYEES;
-27
SELECT EMP_NAME , SALARY,
       DENSE_RANK() OVER(ORDER BY SALARY)
FROM EMPLOYEES;
--28
SELECT EMP_NAME , SALARY,
       DENSE_RANK() OVER(ORDER BY SALARY DESC ) AS EMPRANK
FROM EMPLOYEES
ORDER BY EMPRANK 
LIMIT 3;
--31

-- next series of question
--1 find employees whose salary is less than 55000
select * from employees
where salary < 55000;
--2 display employees from pune and it department
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'IT' AND CITY = 'PUNE';
--3 FIND THE MEPLOYEES WHOSE NAME CONTAINS A
SELECT * FROM EMPLOYEES
WHERE EMP_NAME LIKE '%A%';
--4 SHOW THE EMPLOYEES SORTED BY DEPARTMENT AND THEN SALARY
SELECT * FROM EMPLOYEES
ORDER BY DEPARTMENT , SALARY DESC;
--5 COUNT NUMBER OF EMPLOYEES IN EACH CITY
SELECT COUNT(EMP_ID),city FROM EMPLOYEES
GROUP BY city;
--6 FIND THE HIGHEST SALARY IN EACH DEPARTMENT
SELECT MAX(SALARY), DEPARTMENT FROM EMPLOYEES
GROUP BY DEPARTMENT;
--7 FIND THE LOWEST SALARY IN EACH DEPARTMENT
SELECT MIN(SALARY), DEPARTMENT FROM EMPLOYEES
GROUP BY DEPARTMENT;
--8SHOW DEPARTMENT HAVING AVEARGE SALAYR GREATER THAN 50000
SELECT AVG(SALARY), DEPARTMENT FROM EMPLOYEES
GROUP BY DEPARTMENT
HAVING AVG(SALARY) > 50000;
--9 COUNT EMPLOYEES IN EACH CITY AND DISPLAY ONLLY CITIES HAVING MORE THANONE EMPLOYEES
SELECT COUNT(EMP_ID) AS EMP_COUNT, CITY FROM EMPLOYEES
GROUP BY CITY
HAVING COUNT(EMP_ID) > 1;
--10 FIND TOTAL SALARY PAID DEPARTMENT WISE
SELECT SUM(SALARY) , DEPARTMENT FROM EMPLOYEES
GROUP BY DEPARTMENT;
--11 FIND TOTAL NUMBER OF ORDERS PLACED BY EACH CUSTOMER
SELECT COUNT(O.ORDER_ID), C.CUSTOMER_ID , C.CUSTOMER_NAME 
FROM ORDERS O
JOIN CUSTOMERS C 
ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID , C.CUSTOMER_NAME;
--12 FIND THE CUSTOMERS WHOSE TOTAL PURCHASE AMOUNT IS MORE THAN 1000
 SELECT SUM(O.AMOUNT) , C.CUSTOMER_ID , C.CUSTOMER_NAME
 FROM ORDERS O
 JOIN CUSTOMERS C
 ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID , C.CUSTOMER_NAME
HAVING SUM(O.AMOUNT) > 1000;
--13 find the maximum order amount of each customer
select max(o.amount) , c.customer_id , c. customer_name 
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name;
--14 find the minimum order amount of each customer
select min(o.amount) , c.customer_id , c. customer_name 
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name;
--15 find the average amount of each customers
select avg(o.amount) , c.customer_id , c. customer_name 
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name;
--16 show customers and their order count sorted by number of orders descending
select count(o.order_id) , c.customer_id , c.customer_name
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name
order by count(o.order_id) desc;
--17 find the customers who have eaxactly one order
select count(order_id),customer_id
from orders 
group by customer_id
having count(order_id) = 1;
--18  find the customers who have more than one order
select count(order_id),customer_id
from orders 
group by customer_id
having count(order_id) > 1;
--19 find total amount of all oreders
select sum(amount) from orders;
--20 find the customer with highest total purchase amount
select c.customer_id , c.customer_name , sum(o.amount)
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name
order by sum(o.amount) desc
limit 1;
--21 assign row number based on salary descending
select salary ,
       row_number() over(order by salary desc) as ranking
from employees;
--22 rank employees by salary deascending using rank()
select salary ,
       rank() over(order by salary desc) as ranking
from employees;
--23   rank employees by salary deascending using dense_rank()
select salary ,
       dense_rank() over(order by salary desc) as ranking
from employees;
--24 find the employee with rank 2 
select * from 
(select salary ,
       dense_rank() over(order by salary desc) as ranking
from employees)
where ranking = 2;

--25  find the to 2 highest paid employee  
select * from 
( select salary , emp_name ,
  dense_rank() over( order by salary desc ) as ranking
  from employees)
 where ranking <= 2;
 --26 find the employee with lowest salary using ranking
select * from
(select salary , emp_name,
dense_rank() over(order by salary ) as ranking
from employees)
where ranking = 1;
--27 assign roe_number department_wise
select department , emp_name,
row_number() over(partition by department) 
from employees;
--28 rank employees department wise
select department , emp_name,salary ,
rank() over(partition by department order by salary desc) 
from employees;
--29 find the highest paid employee in each department
select * from 
(select emp_id , emp_name , department , salary,
rank() over(partition by department order by salary desc) as high_salary
from employees)
where high_salary = 1;
--30 find the second highest paid employee in each department
select * from 
(select emp_id , emp_name , department , salary ,
rank() over(partition by department order by salary desc) as high_salary
from employees)
where high_salary = 2;
