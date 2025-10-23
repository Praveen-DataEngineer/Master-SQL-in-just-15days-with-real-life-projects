/*
Your manager wants to get a better understanding of films

Write a query to see the minimum, maximum, average(rounded to 2 decimals),
sum of the replacements costs of the films.
*/

select 
min(replacement_cost),
max(replacement_cost),
round(avg(replacement_cost),2) as average,
sum(replacement_cost)
from film;