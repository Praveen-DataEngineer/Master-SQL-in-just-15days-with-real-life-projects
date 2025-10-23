--Having : Used to filter groupings by aggregationsselect
select
city,avg(amount) as AverageAmount
from sales
group by city
having AverageAmount >150 and count(TransactionID) > 2
order by AverageAmount desc;

/*
In 2020, april 28,29,30 were days with high revenue. 
That's why we want to focus in this task only on these days (filter acoordingly).

Find out what is the average payment amount grouped by customer and day - 
Consider only the days or customers with more than 1 payment
(per customer per day). order by average amount in desc.
*/

select * from payment;

select customer_id,
round(avg(amount),2) as averageamount,date(payment_date) as payment_date, 
count(payment_id) as cnt
from payment
where  payment_date between '2020-04-28 00:00' and '2020-04-30 23:59'
group by customer_id,date(payment_date)
having count(payment_id) > 1
order by averageamount desc;