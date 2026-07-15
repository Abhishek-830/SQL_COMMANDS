-- Date Function 

select current_date() , current_time(),current_timestamp(),now();

-- This function will add 2 days in current date 
select now(),adddate(now(),2);

show databases;

use sakila;

select payment_date from payment;


select payment_date , adddate(payment_date,2) from payment;

select now(),adddate(now(),interval 2 month);

select now() , adddate(now(),interval 1 quarter);

select payment_date, extract(month from payment_date) from payment;

-- Find the month in string  
select payment_date , date_format(payment_date,'%b') from payment;

select * , month(payment_date) from payment
where month(payment_date) = 5;


select *, year(payment_date) from payment
where year(payment_date) = 2006;

-- multiple row function -> Aggregate Function 

-- 1. Distinct Function 

select distinct payment_id from payment;

-- We can'nt write first any column name before the distinct function 
-- select payment_id distinct customer_id from payment;

select * from payment;


select count(payment_date) from payment 
where month(payment_date) = 5 or month(payment_date) =6; 


select *, month(payment_date) from payment 
where amount > 5 and month(payment_date) > 3;

select last_day(payment_date) from payment;


select count(distinct customer_id ) , count(customer_id) from payment 
where date(payment_date) = last_day(payment_date) and amount > 0.5 ; 


