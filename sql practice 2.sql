CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price NUMERIC(10,2)
);

INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mobile','Electronics',25000),
(103,'Headphones','Electronics',3000),
(104,'Shoes','Fashion',2000),
(105,'T-Shirt','Fashion',800),
(106,'Watch','Accessories',5000);
select * from products;

CREATE TABLE sales (
    sale_id INT,
    product_id INT,
    customer_name VARCHAR(50),
    quantity INT,
    sale_date DATE
);

INSERT INTO sales VALUES
(1,101,'Rahul',1,'2025-01-10'),
(2,102,'Priya',2,'2025-01-12'),
(3,101,'Amit',1,'2025-01-15'),
(4,104,'Neha',3,'2025-01-18'),
(5,105,'Rahul',5,'2025-01-20'),
(6,102,'Neha',1,'2025-01-22'),
(7,106,'Amit',2,'2025-01-25'),
(8,104,'Priya',1,'2025-01-28');
select * from sales;

--1 Display all products.
select * from products;

--2 Show product name and price.
select product_name , price from products;

--3 Find products whose price is greater than 5000.
select * from products
where price > 5000
order by price ;

--4 Find all Electronics products.
select product_name , category from products
where category = 'Electronics';

--5 Find products whose name starts with 'M'.
select * from products
where product_name like 'M%';

--6 Display products sorted by price descending.
select * from products
order by price desc;

--7 Find unique categories.
select distinct category from products;

--8 Count total products.
select count(product_id) from products;

--9 Find products priced between 2000 and 10000.
select * from products
where price between 2000 AND 10000;

--10 Find the most expensive product.
select * from products
order by price desc
limit 1;

--11 Count products in each category.
select count(product_id) , category from products
group by category;

--12 Find average price in each category.
select avg(price) , category from products
group by category;

--13 Find highest-priced product in each category.
select max(price) , category from products
group by category;

--14 Find lowest-priced product in each category.
select min(price) , category from products
group by category;

--15 Find total value of products in each category.
select sum(price) , category from products
group by category;

--16 Show categories having more than 2 products.
select count(product_id) , category from products
group by category
having count(product_id) >2;

--17 Find categories whose average price is greater than 10000.
select avg(price) , category from products
group by category
having avg(price) > 10000;

--18 Count products costing more than 5000.
select count(*) from products
where price > 5000;

--19 Find total number of categories.
select count(distinct category) from products;

--20 Find difference between highest and lowest product price.
select max(price) - min(price ) from products;

--21 Display customer name, product name, quantity.
select s.customer_name , p.product_name , s.quantity 
from sales s
join products p
on s.product_id = p.product_id;

--22 Show all sales with product category.
select s.sale_id , s.product_id , p.product_name , p.category
from sales s
join products p
on s.product_id = p.product_id;

--23 Find total quantity sold for each product.
select sum(s.quantity) , p.product_name 
from sales s
join products p
on s.product_id = p.product_id
group by p.product_name;

--24 Find total revenue for each product.
--Hint:
--Revenue = Price × Quantity
select p.product_name , 
sum(p.price * s.quantity) as total_revenue
from sales s
join products p
on s.product_id = p.product_id
group by p.product_name;

--25 Find customers who purchased Electronics products.
select distinct s.customer_name , category 
from sales s
join products p
on s.product_id = p.product_id
where category = 'Electronics';

--26 Assign row numbers based on product price descending.
select product_id , product_name ,
 row_number() over( order by price desc) as row_numebers 
from products;

--27 Rank products by price.
select product_id , product_name ,price,
 rank() over( order by price desc ) as rank 
from products;

--28 Dense rank products by price.
select product_id , product_name ,price,
 dense_rank() over( order by price desc ) as rank 
from products;

--29Find the second most expensive product.
select * from 
(select product_id , product_name ,price,
 dense_rank() over( order by price desc) as rank 
from products) 
where rank = 2 ;

--30Find the top 3 most expensive products.
select * from 
(select product_id , product_name ,price,
 dense_rank() over( order by price desc) as rank 
from products) 
where rank <= 3 ;