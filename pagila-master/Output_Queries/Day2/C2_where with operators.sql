/*
1) how many rentals have not been returned yet(return date is null)?

2) list all payment_id with amount <= $2. Include payment_id and amount
*/
select * from rental;
select count(*) from rental where return_date is null;

select payment_id, amount from payment where amount <= 2 order by amount desc;