/*
Order the customer list by last name(from Z to A), and 
in case of same last name 
the order should be based on the first name(from Z to A)
*/

SELECT 
*
FROM
customer
ORDER BY
last_name desc,
first_name desc;