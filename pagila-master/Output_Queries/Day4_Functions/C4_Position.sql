/*
In this lesson, you have only email and last_name of customers available.

Extract first_name from email and concatenate it with last_name. 
It should be in form of "last_name,first_name"

*/

select email, last_name from customer;

select 
	last_name,
	email,
	last_name || ',' || left(email,position('.' in email)-1) from customer;