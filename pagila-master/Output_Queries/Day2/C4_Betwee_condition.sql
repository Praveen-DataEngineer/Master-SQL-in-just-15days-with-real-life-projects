/*
how many payments have been made on jan 26th and 27th 2020 with amount 
between 1.99 and 3.99?
*/

select * from payment where 
payment_date between '2020-01-26 00:00' and '2020-01-27 23:59' 
and amount between 1.99 and 3.99;