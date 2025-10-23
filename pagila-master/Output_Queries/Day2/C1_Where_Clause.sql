/*
1) How many payments were made by customer with customer_id =101

2) What is the last name of our customer with first name 'ERICA'?
*/


select count(*) from payment where customer_id = 100;

select last_name from customer where first_name = 'ERICA';