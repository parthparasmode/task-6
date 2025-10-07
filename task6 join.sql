
select * from sales

select * from product

select * from customer


-- join examples
--sales to cust

select * from sales as s
inner join customer as c
on s.cust_id = c.cust_id
where age < 60 
order by id limit 10

--subquery
select * from sales where cust_id in (select cust_id from customer where age < 60 ) order by id limit 10

--group by and having
select sum(s.sales), c.segment from sales as s
inner join customer as c
on s.cust_id = c.cust_id
group by c.segment
having sum(sales) > 80000

--subquery
select sum(sales) ,
(select segment from customer as c where c.cust_id = s.cust_id )
from sales as s 
group by segment having sum(sales) > 80000

--sales to product

select * from sales as s
inner join product as p
on s.product_id = p.product_id
where qty > 5
order by s.id 
limit 100

--subquery
select * from sales where qty > 5 and product_id in (select product_id from product ) 
order by id 
limit 100

--group by and having
select avg(s.qty) , p.category from sales as s
inner join product as p
on s.product_id = p.product_id
group by p.category
having avg(s.qty) > 1

--subquery

select avg(qty),
(select category from product as p where p.product_id = s.product_id)
from sales as s
group by category 
having avg(qty) > 1

--sales to product and customer
select * from sales as s
inner join product as p
on s.product_id = p.product_id
inner join customer as c
on s.cust_id = c.cust_id
where qty > 3
order by id 
limit 100

--subquery
SELECT *
FROM sales
WHERE qty > 5
  AND product_id IN (SELECT product_id FROM product)
  AND cust_id IN (SELECT cust_id FROM customer)
ORDER BY id
LIMIT 100;

--group by and having

select min(s.sales) , p.category , c.age from sales as s
inner join product as p
on s.product_id = p.product_id
inner join customer as c
on s.cust_id = c.cust_id
group by p.category ,  c.age
having min(s.sales) > 14
order by age
limit 20

--subquery
select min (sales),
(select category from product as p where p.product_id = s.product_id),
(select age from customer as c where c.cust_id = s.cust_id)
from sales as s
group by category , age
having min(sales) > 14
order by age
limit 20
