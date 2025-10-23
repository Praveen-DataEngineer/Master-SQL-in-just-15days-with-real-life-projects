---lower, upper,length
select upper(email), lower(first_name),length(last_name) from customer;


--left,right
select left(first_name,3) from customer;

select right(first_name,3) from customer;

select right(left(first_name,2),1) from customer;


--concatenate

select first_name,
	last_name,
	left(first_name,1) || '.' || left(last_name,1) || '.' as initials from 
	customer;


--Position

select email,position(last_name in email) from customer;

select email,left(email,position('@' in email)-1) 
	from customer;

select email,left(email,position(last_name in email)-2) from customer;

--Substring: Used to extract a substring from a string

--syntax: substring(string from start [for length])

select email, substring(email from 2) from customer;

select email, 
	substring(email from position('.' in email)+1 for length(last_name))
	from customer;

select email, 
	substring(email from position ('.' in email)+1 for 3) 
	from customer;

select email, 
	substring(email from position ('.' in email)+1 for  length(last_name))
	from customer;