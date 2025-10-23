/*
1) How many movies are there that contain the word 'Saga' in the description 
and where the tilte starts either with 'A' or ends with'R'.
Use the alias 'no_of_movies'.

2) create a list of all customers where the first_name contains 'ER' and 
'A' as the 2nd letter.
Order the result by last_name desendingly.

3) How many payments are there where the amount is either 0 or is between 3.99 
and 7.99 and in the same time has happened on 2020-05-01

*/

select count(*) as no_of_films from film where description like '%Saga%' 
and 
(title like 'A%' or title like '%R');

select * from customer where
first_name like '_A%' and first_name like'%ER%' order by last_name desc;

select count(*) from payment 
where (amount = 0 or amount between 3.99 and 7.99)
and payment_date between '2020-05-01' and '2025-05-02';