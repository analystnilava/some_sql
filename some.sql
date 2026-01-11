use mydatabase

select * from customers

-- retrive that customer whose is not =! 0
select * from customers 
where score !=0

-- retrive customer from Germany
select * from customers 
where country = 'Germany'

-- make your code in assending order
select * from customers
order by score asc  

-- make your code in dessending order
select * from customers
order by score desc  

-- retrive all customers and sort the result by the country and then the highet score 
 select * from customers
 order by country asc , score desc
 
 -- combine rows with the same value aggregate column by anothor column
 -- find the total score of each country 
 
 select country, 
 sum(score) as scores
 from customers
 group by country;
 
 -- find the total score and total number of customer for each country
 
 select country, 
 sum(score) as scores,
 count(id)  as number_of_customer
 from customers
 group by country
--  having scores > 800
 
 -- find the average score of each country considers the customer with there score not equal
--  to 0 and return only this country with an average score greter than 430
 select
 first_name,
 country,
 round(avg(score) , 2)as avg_scores
 from customers 
 where score != 0
 group by first_name,country 
 having avg_scores > 430

-- return unique list of all countries 
select DISTINCT country
from customers;

-- retrive top 3 customers of there highest score 
select first_name , score 
from customers 
order by score desc 
limit 3

 select * from orders
 -- get two more recent order
  select * from orders
  order by order_date desc 
  limit 2 
  
-- -- -- -- -- -- -- -- -- DDL-- -- -- -- -- -- -- -- -- -- 
-- create a table called person1
create table person1(
	ID int AUTO_INCREMENT PRIMARY KEY,
    _NAME VARCHAR(50) NOT NULL,
    BIRTH_DATE DATE ,
    PHONE VARCHAR(50)  
) 
SELECT * FROM person1

INSERT INTO person1 (_NAME , BIRTH_DATE , PHONE )
VALUES ('NILAVA BANERJEE', '2003-04-13', '7439046675'),
('ROHAN HALDER', '2004-06-01', '9874631928'),
('DONA SAMADDER', '2001-04-03', '9857635928'),
('ARGHDEEP PAL', '2003-08-05', '9825634865');


insert into customers( id , first_name , country, score)
values ( 6 , " anana " ,'usa' , null),
		( 7 , " LALU" ,'NULL' , '100'),
		( 8 , " SANU" ,null , null)

insert into customers( id , first_name , country, score)
values ( 8 , " SANU" ,null , null)
update customers
set score = 0
where id = 6

-- change the score of customers with id 7 to score  0 update the country uk
update customers 
set score = 0,
	country = 'uk'
where id = 7

-- update all customers with a null score by setting their score 0
update customers 
set score = 0
where score is null  
limit 10

-- delete all customers with id is greater than 6
Delete from customers
where id > 6

update customers 
set score = 1000
where country = 'usa'
limit 10;
