/*
Create a annonymized version of the email address

It should be first_character, followed by '***' and 
then last part starting with '@'

*/

select email from customer;

select left(email,1) || '***' || right(email,19) as anonymized_email
	from customer