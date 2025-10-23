/*
how many movies are there that contain the word documentary in description

how many customers are there with a first name that is 3 letters long and 
either 'X' or a 'Y' as the last letter in last name
*/


select count(*) from film where description like '%Documentary%';

select count(customer_id) from customer where first_name like '___' and
(last_name like '%X' or last_name like '%Y');