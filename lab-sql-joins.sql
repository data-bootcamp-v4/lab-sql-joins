use sakila; 
select * from film ; 

#1
select * from category ; 
select * from film_category; 
select 
count(fc.film_id) as Total, 
c.name as CategoryName
from film_category as fc 
join category as c on  c.category_id = fc.category_id
group by c.name; 

#2
select * from store;  # has address id
select * from address; # has address id and city id 
select * from city; # has city id and country id 
select * from country; # has country id and country name 

select
s.store_id as Store, 
a.address as Address, 
ci.city as City, 
co.country as country 
from store as s 
join address as a on s.address_id = a.address_id
join city as ci on ci.city_id = a.city_id
join country as co on co.country_id = ci.country_id
order by s.store_id;  

#3 
select * from store; #has manager staff id 
select * from payment;  # has customer id, staff id, amount 
select * from inventory;  # has store id 
select * from customer;  # has store id 
select * from staff; # has store id

select 
s.store_id as Store,  
sum(p.amount) as Revenue 
from store as s 
join payment as p on s.manager_staff_id = p.staff_id 
group by s.store_id;  

#4
select * from film; # has film length 
select * from film_category; # has film id 
select * from category; # has category name, id 

select 
avg(f.length) as avgDuration, 
c.name as Category
from film as f 
join film_category as fc on f.film_id = fc.film_id
join category as c on c.category_id =  fc.category_id
group by c.name; 

#5 
select 
avg(f.length) as avgDuration, 
c.name as Category
from film as f 
join film_category as fc on f.film_id = fc.film_id
join category as c on c.category_id =  fc.category_id
group by c.name
order by avgDuration desc 
limit 10;
 
 #6
select * from rental; # rental id 
select * from inventory; # has film id 
select * from film; 

select 
count(r.rental_id) as TotalRentals,
f.film_id as FilmId, 
f.title as Title 
from film as f 
join inventory as i on i.film_id = f.film_id
join rental as r on r.inventory_id = i.inventory_id
group by FilmId, Title 
order by TotalRentals desc; 

#7
select * from film; 
select * from inventory; #has film id, store id 
select * from rental; #has inventory id 
select * from store;  # has store id 

select
 f.title, 
 f.film_id,
 s.store_id 
 from film as f 
 join inventory as i on i.film_id = f.film_id
 join store as s on s.store_id = i.store_id
where f.title = 'ACADEMY DINOSAUR';

#8
select * from inventory; # has film id 
select * from film;

select 
 f.title,
i.inventory_id as inventory,
case when count(i.inventory_id)> 0
then 'Available' else 'Not Available'
end as availability_status
from film as f 
join inventory as i on i.film_id = f.film_id
group by f.film_id, f.title, i.inventory_id; 



