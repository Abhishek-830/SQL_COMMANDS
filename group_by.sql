use sakila;

select * from payment;

select sum(amount) from payment;

select sum(amount) from payment where customer_id =2 ;

select sum(amount) from payment where customer_id in (2,3);

-- Group BY 

select amount from payment where payment_id = 5;


select customer_id from payment group by customer_id ;

select customer_id , sum(amount) from payment group by customer_id;

select sum(amount),staff_id from payment group by staff_id; 

select customer_id , sum(amount),count(customer_id) from payment group by customer_id;


select staff_id , sum(amount), count(amount) from payment group by staff_id;


-- find how many time each amount is visible 
select count(*),amount from payment group by amount;

-- try to get the total amount the max amount value and total transaction done by each customer 
select sum(amount),max(amount),count(customer_id) , customer_id from payment group by customer_id;

-- find total amount spend by each staff and along with each customer they served only after the payment id = 9

select * from payment;

select staff_id,sum(amount) ,count(customer_id) from payment where payment_id>9 group by staff_id;

-- find total amount spend avg amount spend,total transaction done in each month 

select (payment_date) from payment;

select sum(amount), avg(amount) ,count(customer_id) ,month(payment_date) 
from payment group by month(payment_date) order by month(payment_date);

-- Get total max avg , done for the first week of each month for may june and july 

 select sum(amount), avg(amount) ,count(customer_id), month(payment_date)
 from payment where month(payment_date) in (5,6,7) and 
 day(payment_date) between 1 and 7 group by month(payment_date) ;
 
 


 