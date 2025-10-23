/*

Count:
Count(*) and count(column_name)
Both will give the same result, but
when we use 
--> count(column_name) - null values in that column are not counted.
--> count(*) - count all rows in the table, including null values.
--> count(1)- count all rows in table similar to count(*), 
as it assigns non null value (1) to each row and count them

*/

select count(distinct first_name) from customer;

select count(*) from customer;