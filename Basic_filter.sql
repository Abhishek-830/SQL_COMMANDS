show databases;

create database regex_14;

show databases;

use regex_14;

show tables;

create table students(id int,name char(10));

show tables;

-- use database

use sakila;

show tables;

-- explain tables structure

desc actor;

select * from Actor;

select actor_id , first_NAme from actor;

select first_name , actor_id , actor_id *10 from actor;

select * from actor where first_Name = "Ed";

select * from actor where actor_id = 3;

select * from actor where actor_id > 3;

select * from actor where actor_id <> 3;

select * from actor where first_name = "Nick";

select * from actor where actor_id > 3 and actor_id < 7;

select * from actor where first_name > 'A';

select * from actor where actor_id = 3 and actor_id =5;

select * from actor where actor_id >3 or actor_id =5;

select * from actor where actor_id = 2 or actor_id > 3 and actor_id =1;

select * from actor where actor_id >2 and actor_id > 4 or actor_id =7;


