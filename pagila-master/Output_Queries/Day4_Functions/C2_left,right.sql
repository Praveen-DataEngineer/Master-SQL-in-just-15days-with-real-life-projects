/*
Extract last 5 characters of email

email always ends with '.org'. How can you extract just '.' from email?


*/

 select email,right(email,5) from customer;

select email,left(right(email,4),1) from customer