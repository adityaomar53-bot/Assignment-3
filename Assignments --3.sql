create database assignment3;

use assignment3;
create table customer
(
customer_id int, 
customer_name varchar(20),
city varchar(20)
);

select * from customer;

insert into customer
values
(1, "John_Smith", "Newyork"),
(2, "Mary_Johnson", "Chicago"),
(3, "Peter_Adams", "LosAngles"),
(4, "Nancy_Miller", "Houstan"),
(5, "Robert_White", "Miami");

create table order_
(
order_id int,
customer_id int, 
order_date date,
amount int
);
select * from order_;

insert into order_
values
(101,1,"2024-10-01",250),
(102,2,"2024-10-05",300),
(103,1,"2024-10-07",150),
(104,3,"2024-10-10",450),
(105,6,"2024-10-12",400);

select * from order_;

create table payments
(
payment_id int,
customer_id int, 
payment_date date,
amount int
);

select * from payments;

insert into payments
values
(301,1,"2024-10-02",250),
(302,2,"2024-10-06",300),
(303,3,"2024-10-11",450),
(304,4,"2024-10-15",200);

select * from payments;

create table employees
(
employee_id int, 
employee_name varchar(20),
Manager_id int
);

select * from employees;

insert into employees
values
(1,"Alex_Green", 0),
(2,"Brian_Lee", 1),
(3,"Carol_Ray", 1),
(4,"David_Kim", 2),
(5,"Eva_Smith", 2);

select * from employees;

select * from customer;
select * from order_;

SELECT customer_id, customer_name
FROM customer c
JOIN order_ o
ON c.customer_id = o.customers_id;


SELECT
customer_id,
customer_name,
city from customer as c
left join order_ as o
on c.customer_id = o.customers_id
order by c.customer_id;

select * from order_ as o
right join customer as c
on o.customers_id = c. customer_id;

select * from order_ as o
inner join customer as c
on o.customers_id = c. customer_id;

SELECT
customer_id,
customer_name
from customer as c
left join order_ as o
on c.customer_id = o.customers_id
where o.customers_id is null;

select *
 from customer c
 left join order_ o
 on c.customer_id = o.customers_id
 left join payments p
 on o.customers_id = p.customer_id;
 
 select * from customer
 cross join order_;
 
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.amount,
    p.payment_id,
    p.amount
FROM customer c
LEFT JOIN order_ o 
    ON c.customer_id = o.customers_id
LEFT JOIN payments p 
    ON c.customer_id = p.customer_id
ORDER BY c.customer_id;
 
----------------------------------thr end--------------------------------- 

