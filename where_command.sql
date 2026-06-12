show databases;

use sakila;

show tables;

select * from actor;

select actor_id , first_name from actor;

-- Lets Say 

select  first_name , actor_id from actor  where actor_id= 3;

select * from actor where actor_id > 2 or actor_id<7;

-- in between operator lower value comes first higher comes after that 
select * from actor where actor_id  between 2 and  7;

-- in operator --Checl Specific Value 

select * from actor where actor_id in(2,7);

select * from actor where first_name in('Nick','ED');

 --- not in will reverse the decision of in 
 
 select * from actor where actor_id not in(2,7);
 
-- like operator 

 -- like keywords = % (zero or more characters ) 
 -- A% => first letter A after A Every word can come 
 
 select * from actor where first_name='A';

 select * from actor where first_name like 'A%';
 
select * from actor where first_name like 'ED%';
  
-- last Alpabet of word have to be A 
 select * from actor where first_name like '%A';
 
select * from actor where first_name like '%T';
 
-- first and last character should be Start from A
 
select * from actor where first_name like 'A%A';

-- at any place A can comes 

select * from actor where first_name like '%A%';

-- R R 
select * from actor where first_name like '%R%R';


-- Underscore Keywords in like ( _represent only one character)

select * from actor where first_name like '__';

-- Name Should Have to be two letter atleast maximum can be as much as 

select * from actor where first_name like 'A_%';

-- second charactrer will be A
select * from actor where first_name like '_A%';

-- Second Last Character Should be R
select * from actor where first_name like '%R_';

-- Second Character Should Be A And second last character Have to R
select * from actor where first_name like '_A%R_';

select * from actor where first_name like 'c%n_';

select * from actor where first_name like '%A%A%A%'; 

select * from actor where first_name like '%D__';

select * from actor where first_name like '%AA%';

select * from actor where first_name like '_____%';







