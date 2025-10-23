/*
you need to create a list for the support team of all rental durations of 
customer with customer_id 35

which customer has longest average rental duration?
*/

select customer_id,
	 return_date -rental_date as rental_duration
	from rental  where customer_id =35;

select customer_id,
	 avg(return_date -rental_date) as rental_duration
	from rental group by customer_id
	order by rental_duration desc;