/*

1) Create a list of all the distinct districts customers are from
2) What is the latest rental date
3) How many films does the company have
4) How many distinct last_names of the customers are there
*/


select distinct district from address;

select rental_date from rental order by rental_date desc limit 1;

select count(*) from film;

Select count(distinct last_name) from customer;