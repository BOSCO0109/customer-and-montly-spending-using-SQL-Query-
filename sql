create table customers(
customer_id int,
customer_name varchar(50),
city varchar (20),
signup_date date
);

create table product(
product_id int,
product_name varchar(40),
category varchar(40),
price int
);

create table orders(
order_id int,
customer_id int,
order_date date,
total_amount int
);

create table transcations(
transaction_id int,
order_id int,
payment_method varchar (30),
payment_status varchar (15),
transaction_date date
);

#Top 10 customers by spending

select * from customers;

SELECT customer_id, SUM(total_amount) total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

#Revenue by city

select c.city , sum(o.total_amount) as revenue_city from customers c join orders o on c.customer_id = o.customer_id group by c.city order by sum(o.total_amount);

#Payment method usage

select distinct(payment_method) , count(*) total_transactions from transcations group by payment_method;

#failed payment

select count(payment_status) as failed_payment from transcations where payment_status = 'Failed';

#Monthly revenue

select sum(total_amount) as total_amount , monthname(order_date) as months from orders group by monthname(order_date) order by months;
