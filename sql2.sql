create database pr2;
use pr2;
 create table customers2(
customer_id int,
firstname varchar(20),
lastname varchar(20),
email varchar(20),
registrationdata date );

INSERT INTO customers2 VALUES
(1, 'John', 'Doe', 'john@gmail.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane@gmail.com', '2022-11-02'),
(3, 'Rahul', 'Sharma', 'rahul@gmail.com', '2023-01-10'),
(4, 'Priya', 'Patel', 'priya@gmail.com', '2023-05-20'),
(5, 'Amit', 'Shah', 'amit@gmail.com', '2023-08-12'),
(6, 'Neha', 'Verma', 'neha@gmail.com', '2024-02-18'),
(7, 'Karan', 'Mehta', 'karan@gmail.com', '2024-04-25'),
(8, 'Pooja', 'Desai', 'pooja@gmail.com', '2024-07-30'),
(9, 'Vikas', 'Joshi', 'vikas@gmail.com', '2025-01-05'),
(10, 'Anjali', 'Rao', 'anjali@gmail.com', '2025-06-15');

create table orders2(
order_id int,
customer_id int,
order_date date,
total_amount int);

INSERT INTO orders2 VALUES
(101, 1, '2024-01-15', 2500),
(102, 2, '2024-02-10', 4000),
(103, 1, '2024-03-05', 1500),
(104, 3, '2024-03-20', 6000),
(105, 4, '2024-04-12', 3500),
(106, 5, '2024-05-18', 8000),
(107, 2, '2024-06-25', 2000),
(108, 6, '2024-07-10', 4500),
(109, 3, '2024-08-15', 3000),
(110, 7, '2024-09-05', 7000),
(111, 8, '2024-10-12', 5500),
(112, 1, '2025-01-20', 5000),
(113, 9, '2025-02-14', 2500),
(114, 5, '2025-03-22', 9000),
(115, 10, '2025-05-30', 4000);


CREATE TABLE employees2 (
    emp_id INT,
    emp_name VARCHAR(30),
    manager_id INT,
    department VARCHAR(30),
    salary INT
);

INSERT INTO employees2 VALUES
(1, 'Amit', 3, 'IT', 35000),
(2, 'Rahul', 3, 'HR', 40000),
(3, 'Priya', 3, 'IT', 70000),
(4, 'Neha', 2, 'Sales', 30000),
(5, 'Raj', 2, 'HR', 45000),
(6, 'Karan', 3, 'IT', 50000),
(7, 'Pooja', 5, 'Sales', 32000),
(8, 'Vikas', 3, 'IT', 80000),
(9, 'Anjali', 8, 'HR', 38000),
(10, 'Mohan', 8, 'Sales', 42000);

select * from customers2
inner join orders2 on customers2.customer_id=orders2.customer_id;

select * from customers2
left join orders2 on customers2.customer_id=orders2.customer_id;

select * from customers2
right join orders2 on customers2.customer_id=orders2.customer_id;

select * from customers2
left join orders2 on customers2.customer_id=orders2.customer_id
union
select * from customers2
right join orders2 on customers2.customer_id=orders2.customer_id;

select * from orders2
where (select avg(total_amount) from orders2) < total_amount;

select * from employees2 
where (select avg(salary) from employees2) < salary;

alter table customers2 rename column registrationdata to registrationdate;

select year(order_date),month(order_date) from orders2;

select datediff(curdate(),order_date) from orders2 ;

select date_format(order_date,'%m-%d-%y') as order_fdate from orders2;

select concat(firstname,lastname) from customers2;

select firstname,replace(firstname,'John','johnathan') as uname from customers2;

select upper(firstname),lower(firstname) from customers2;

update customers2
set email=trim(email);

select order_id,total_amount
,sum(total_amount) over(partition by order_id) as TAMOUNT
from orders2;

select total_amount,order_id,
rank() over(order by total_amount desc) as rank_position
from orders2;

select total_amount,order_id,
case
    when total_amount>=8000 then '50%'
    when total_amount<=8000 and total_amount>=3000 then '20%'
    else '5%'
end as category
from orders2;


select emp_id,salary,
case 
    when salary>=50000 then 'high'
    when salary<=50000 and salary>=40000 then 'med'
    else 'low'
end as salary_category 
from employees2;