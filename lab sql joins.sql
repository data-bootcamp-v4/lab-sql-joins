use sakila;
-- 1
select*
from film_category;

select *
from category;

select f_c.category_id, c.category_id
from film_category as f_c
right join category as c
on c.category_id = f_c.category_id;

-- 2
select *
from store
limit 5;

select *
from country
limit 5;

select * 
from city 
limit 5;

select s.store_id, ci.city, co.country
from store as s
join address as a
 on s.address_id = a.address_id
join city as ci
 on ci.city_id = a.city_id
join country as co
 on co.country_id = ci.country_id;
 
-- 4

select *
from payment
limit 5;

select s.store_id, sum(p.amount) as total_revenue
from store as s
 join staff as st
on s.store_id = st.store_id
join rental as r
 on r.staff_id = st.staff_id
 join payment as p
 on p.rental_id = r.rental_id
 group by s.store_id;
 
-- 5

select f_c.category_id, avg(f.length) as '  average film running time'
from film_category as f_c
 join film as f
on f_c.film_id = f.film_id 
group by f_c.category_id;


