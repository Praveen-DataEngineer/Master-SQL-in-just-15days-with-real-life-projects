/*
EXTRACT -- Used to extract parts of timestamp/date,
syntax -- extract(field from column)
*/

select extract (day from rental_date), count(*) from rental
group by extract (day from rental_date) order by count(*) desc;


/*
TO_CHAR --Used to get custom formats timestamp/date/numbers

output is always a TEXT

syntax -- TO_CHAR(date/time/interval, format)
*/

select extract(month from payment_date) as mnth, 
to_char(payment_date, 'Dy-Mon-YY') as date
from payment group by extract(month from payment_date), date;

/*
INTERVAL & TIMESTAMPS -- 


*/
select current_date,
	rental_date,
	(current_date - rental_date) as difference 
	from rental;

select current_date,
	rental_date,
	extract(day from current_date - rental_date) as difference 
	from rental;