-- 1. What is the total amount each customer spent on Zomato?
select s.userid, sum(p.price) as total_spent
from sales as s
join product as p
on s.product_id = p.product_id
group by s.userid;

-- 2. How many days has each customer visited Zomato?
select userid, count(distinct created_date) as distinct_days
from sales
group by userid;

-- 3. What was the first product purchased by each customer?
select * 
from (select *, rank() over (partition by userid order by created_date asc) as rnk
from sales) as a
where rnk = 1;

-- 4. What is the most purchased item on the menu and how many times was it purchased by all customers?
select userid, count(product_id) as cnt
from sales
where product_id in (select product_id from (select product_id
from sales
group by product_id
order by count(product_id) desc
limit 1) as a)
group by userid;

-- 5. Which item was the most popular for each customer?
select userid, product_id, most_popular from (select *, rank() over (partition by userid order by most_popular desc) as rnk
from (select userid, product_id, count(product_id) as most_popular
from sales
group by userid, product_id) as a) as b
where rnk = 1;

-- 6. Which item was purchased first by the customer after they became a member?
select userid, product_id
from (select *, rank() over (partition by userid order by created_date) as rnk
from (select s.userid, s.created_date, s.product_id, g.gold_signup_date
from sales as s
join goldusers_signup as g
on s.userid = g.userid and s.created_date > g.gold_signup_date) as a) as b
where rnk = 1;

-- 7. Which item was purchased just before the customer became a member?
select userid, product_id
from (select *, rank() over (partition by userid order by created_date desc) as rnk
from (select s.userid, s.created_date, s.product_id, g.gold_signup_date
from sales as s
join goldusers_signup as g
on s.userid = g.userid and s.created_date <= g.gold_signup_date) as a) as b
where rnk = 1;

-- 8. What is the total orders and amount spent for each member before they became a member?
select b.userid, count(b.created_date) as total_orders, sum(b.price) as total_amount_spent
from (select s.userid, s.created_date, s.product_id, p.price, g.gold_signup_date
    from sales as s
    join goldusers_signup as g
	on s.userid = g.userid and s.created_date <= g.gold_signup_date
    join product as p
	on s.product_id = p.product_id
) as b
group by b.userid;

-- 9. If buying each product generates points for example 5rs = 2 Zomato point and each product has different purchasing points for example for product(p1) 5rs = 1 Zomato point, for example product(p2) 10rs = 5 Zomato point and product(p3) 5rs = 1 Zomato point. Calculate points collected by each customers till now.
select userid, sum(total_points)*2.5 as zomato_points
from (select c.*, round(amount/points,0) as total_points
from (select b.*, case when product_id = 1 then 5 when product_id = 2 then 2 when product_id = 3 then 5 else 0 end as points 
from (select userid, product_id, sum(price) as amount
from (select s.*, p.price
from sales as s
join product as p
on s.product_id = p.product_id) as a
group by userid, product_id) as b) as c
order by userid, product_id) as d
group by userid;

-- 10. Rank all the transaction of the customers?
select *, rank() over(partition by userid order by created_date) as rnk from sales;

-- 11. Rank all the transactions for each member whenever they are a Zomato gold member for every non-gold member transaction mrk as na? 
select userid, created_date, product_id, rnkk
from (select b.*, case when rnk = 0 then 'NA' else rnk end as rnkk
from (select a.*, case when gold_signup_date is null then 0 else rank() over (partition by userid order by created_date desc) end as rnk
from (select s.userid, s.created_date, s.product_id, g.gold_signup_date
from sales as s
left join goldusers_signup as g
on s.userid = g.userid and s.created_date > g.gold_signup_date) as a) as b) as c
