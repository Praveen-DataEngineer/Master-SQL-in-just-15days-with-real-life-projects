/*
which of the two employees(staff_id) is responsible for more payments?

which of the two is responsible for a higher overall payment amount?

how do these amounts change if we don't consider amounts equal to 0?
*/

select staff_id, sum(amount), count(amount)
	from payment
	group by staff_id
	order by sum(amount) desc;

select staff_id, sum(amount), count(*)
	from payment
	where amount > 0
	group by staff_id
	order by sum(amount) desc;


-- Group by multiple columns

select 
category,
sale_date,
count(product_name) as total_items_sold,
sum(amount) as total_sales_amount
from sales
group by category, sale_date
order by category, sale_date


/*
There are two competitions between two employees

which employee had the highest sales amount in a single day?

which employee had the most sales in single day?
(not counting payments where amount = 0)
*/

select * from payment;

select 
staff_id,
sum(amount), date(payment_date)
from payment
group by staff_id, date(payment_date) order by sum(amount) desc;

select 
staff_id,
sum(amount), date(payment_date),count(*)
from payment
where amount >0
group by staff_id, date(payment_date) order by sum(amount) desc;