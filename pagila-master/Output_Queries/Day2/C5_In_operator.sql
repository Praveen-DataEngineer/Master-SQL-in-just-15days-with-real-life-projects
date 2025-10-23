/*
there are 6 complaints about their payments
customer_id : 12,25,67,93,124,234
The concerned payments are all the payments of these customers 
with amounts 4.99,7.99,9.99 in Jan 2020

Write a sql query to get a list of the concerned payments
*/


SELECT * FROM payment
	WHERE 
	customer_id in (12,25,67,93,124,234)
	AND amount in(4.99,7.99,9.99)
	AND payment_date between '2020-01-01' and '2020-02-01';