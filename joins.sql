USE sakila;

SELECT c.name, COUNT(*)
FROM category c 
INNER JOIN film_category fc
ON c.category_id = fc.category_id
INNER JOIN film f
ON f.film_id = fc.film_id
GROUP BY c.name;

SELECT s.store_id, c.city, co.country
FROM store s 
INNER JOIN address a
ON s.address_id = a.address_id
INNER JOIN city c
ON a.city_id = c.city_id
INNER JOIN country co
ON c.country_id = co.country_id;

SELECT s.store_id, SUM(p.amount)
FROM store s
INNER JOIN staff st
ON s.store_id = st.store_id
INNER JOIN payment p
ON p.staff_id = st.staff_id
GROUP BY s.store_id;

SELECT c.name, AVG(f.length)
FROM category c 
INNER JOIN film_category fc
ON c.category_id = fc.category_id
INNER JOIN film f
ON f.film_id = fc.film_id
GROUP BY c.name;











