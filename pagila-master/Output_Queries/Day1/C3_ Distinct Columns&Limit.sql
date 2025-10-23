/*
	A marketing team member asks you abouth the different prices that have been paid.
	To make them easier, order the prices from high to low
*/

SELECT 
DISTINCT amount
FROM
payment
ORDER BY
amount DESC;