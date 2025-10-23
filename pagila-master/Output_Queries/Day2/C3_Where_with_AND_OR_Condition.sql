/*
1) list all payments of customers 322,346,354 where amount is either less than 2$ or greater than 10$
2) it should be order by customer1st(asc) and then order by amount in desc*/


select 
	* 
	from 
	payment 
	where customer_id =322 or customer_id = 346 or customer_id = 354
	and (amount < 2 or amount > 10) 
	order by customer_id asc, amount desc;