

USE sakila;
-- QUESTION 1
-- Find the number of films per category


SELECT category.name,
       COUNT(film_category.film_id) AS number_of_films
FROM film_category
INNER JOIN category
    ON film_category.category_id = category.category_id
GROUP BY category.name; 


-- QUESTION 2
-- Display the store ID, city and country of each store.

SELECT * FROM store;

SELECT * FROM address LIMIT 10;

SELECT * FROM city LIMIT 10;

SELECT * FROM country LIMIT 10;


SELECT store_id, city, country
FROM store 
INNER JOIN address
ON store.address_id = address.address_id
INNER JOIN city
ON address.city_id = city.city_id
INNER JOIN country
ON city.country_id = country.country_id;


-- QUESTION 3
-- Calculate the total revenue per store.

SELECT * FROM payment LIMIT 10;

SELECT * FROM staff LIMIT 10;

SELECT * FROM store;


SELECT store.store_id,
	SUM(payment.amount) AS total_revenue
FROM payment
INNER JOIN staff
	ON payment.staff_id = staff.staff_id
INNER JOIN store
	ON staff.store_id = store.store_id
GROUP BY store.store_id;

-- QUESTION 4
-- Calculate the average running time of films per category.

SELECT * FROM film LIMIT 10;

SELECT * FROM film_category LIMIT 10;

SELECT * FROM category LIMIT 10;


SELECT category.name,
	AVG(film.length) AS duration
FROM film
INNER JOIN film_category
	ON film.film_id = film_category.film_id
INNER JOIN category
	ON film_category.category_id = category.category_id
GROUP BY  category.name;