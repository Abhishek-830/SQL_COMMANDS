show databases;

 use sakila;
 
 -- fucntion
 -- block of code ==> code reuseable and readable 
 -- predefine and user define function 
 
 -- predefine functiin ==>> scaler function 
 -- scaler applied on each row 
 
 
 select lower(first_name) , last_name from actor ;
 
 -- concat function is used for to combine multiple columns values 
 
 select first_name , last_name , concat(first_name,last_name) from actor;
 
  select first_name , last_name , concat("MR",first_name,' ',last_name) from actor;
  
select first_name , last_name , concat("MR",first_name," ",last_name,' ','regex' ) from actor;

select * from actor;

 select * from actor where concat(first_name,last_name) = "Edchase";
 
 select * from actor where concat(first_name ,last_name) like '%a';

-- we can use it with the select also 

 select *,concat(first_name ,last_name) from actor where concat(first_name ,last_name) like '%a';
 
 select * ,concat(first_name ,last_name) from actor 
 where concat(first_name ,last_name) like '%A%A%';
 
 
 -- Concat with seprator 
 select first_name , last_name, concat(first_name , last_name), 
 concat_ws('_',first_name,last_name) from actor;

select first_name,last_name ,concat('MR','-',first_name,last_name),
concat_ws('-','MR',first_name,last_name) from actor ;
 
-- substring => it's use for to extract the text from string 

select first_name , last_name , substr(last_name,2) from actor;

-- thier is a major diff b/w index here if we write the(last_name , 1,5) it will give the text from 1 to 5
-- but substr(last_name,2,5) it will not goes from 2 to 5 it will get the data of which have the 5 text or words 

select first_name , last_name , substr(last_name,2,5) from actor;

-- it will get last two character of text 
select first_name ,last_name ,substr(last_name,-2) from actor;

-- it will get 2 two characters from the last four 
select first_name , last_name , substr(last_name,-4,2) from actor;


-- Q.find the data where column first_name contain A or E 

-- their are three method we can do it 

-- 1.
select * from actor where first_name like 'A%' or first_name like 'E%';

-- 2. by using substring method

select * , substr(first_name,1,1) from actor where 
substr(first_name,1,1) = 'A' or substr(first_name,1,1) ='E';

-- 3. 
select * , substr(first_name,1,1) from actor where 
substr(first_name,1,1) in ('A','E');

-- replace()

select first_name , replace(first_name , 'A','#') from actor;






