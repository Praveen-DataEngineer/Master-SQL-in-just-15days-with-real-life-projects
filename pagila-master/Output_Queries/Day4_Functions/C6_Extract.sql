/*

You need to analyze the payment table and find out the following.

what is the month with the highest total payment?

whats the day of the week with the highest total payment amount?
(0 is sunday)

What is the highest amount 1 single customer spend in a week?
*/

select * from payment;

select extract(month from payment_date) as mnth, 
	sum(amount) as total_amount
from payment
group by mnth
order by total_amount desc;

select extract(DOW from payment_date) as week,
	sum(amount) as total_month
from payment
group by 
	week
order by total_month desc;

select customer_id,
	extract(week from payment_date) as week,
sum(amount) as total
from payment
group by 
	customer_id,
	extract(week from payment_date)
order by 
total desc;