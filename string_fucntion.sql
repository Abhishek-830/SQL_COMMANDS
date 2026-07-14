show databases;

use sakila;

-- it's used for testing purpose 
select 100; 

-- trim() => it's used for to remoce space from word but the noted point here is is remove the space from start
-- to end not from mid
-- char_length() => This function is used for to find the length of word 

select char_length('abhishek   ');

select char_length(trim('abhishek    '));

select trim(both  'a' from 'aaanaman');  -- in this query trim() will remove the a from start to end not from mid 

-- if we use replace() at the place of trim it will remove all a 

select replace('aaanaman','a','#');


select * from actor;

select last_name, trim(both 'A' from last_name) from actor;


-- lpad / rpad => this function is used for to add the particular digit in the left or right side 

select lpad(10924,6,4);

-- till now we learn the concat(),concat_ws(),trim(),lpad/rpad(),char_length()

-- number function =>
-- 1.round() => this function will round of the value as per round of rule 

select round(23.68);

-- in this statement the round of will convert .68 into 7 if the digit is higher than after .6

select round(23.68),round(23.68,1);

select round(23.68) , round(23.48,1);
 
-- convert the before decimal digit 

select 23.68 , round(23.68,-1);

select 23.68 , round(345.68,-2);

-- truncate() is used for to get the particular values from digit 
select truncate(23.456,1);

-- floor() => this function will remove all the values after decimal 
select floor(5.999999);

-- ceil() => This will update the values before the decimal for it does'nt matter the 
-- after the values have 5 or more than 5 

select ceil(5.000001);

select distinct(amount) from payment;

select count(distinct(first_name)) from actor;






