/*
1) You need to create an annonymized version of email as
(M***S***@sakilacustomer.org)

2) in the second query (***Y.S***@sakilacustomer.org)
*/

select 
email,
left(email,1) || '***' || '.' ||
	substring(email from position('.' in email) for 2) || '***' ||
	substring(email from position('@' in email))
 from customer;


select 
email,
'***' || substring(email from position('.' in email)-1 for 3) || '***' || 
	substring(email from position('@' in email)) from customer;