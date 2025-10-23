/*
In the email system, there was a problem with names where either the 
first_name or the last_name is more than 10 characters long.

Find these customers and output the list of these first and last names in all 
lower

*/

select lower(first_name),lower(last_name),lower(email)
	from customer
where length(first_name) >10 or length(last_name) > 10; 