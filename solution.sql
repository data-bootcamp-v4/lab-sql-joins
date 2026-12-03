USE sakila;

-- Exercise 1
SELECT
    c.name AS category,
    COUNT(fc.film_id) AS number_of_films
FROM category AS c
JOIN film_category AS fc
    ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name;

-- Exercise 2
SELECT
    s.store_id,
    ci.city,
    co.country
FROM store AS s
JOIN address AS a
    ON s.address_id = a.address_id
JOIN city AS ci
    ON a.city_id = ci.city_id
JOIN country AS co
    ON ci.country_id = co.country_id;
    
    -- Exercise 3
SELECT
    s.store_id,
    ROUND(SUM(p.amount), 2) AS total_revenue
FROM store AS s
JOIN staff AS st
    ON s.store_id = st.store_id
JOIN payment AS p
    ON st.staff_id = p.staff_id
GROUP BY s.store_id;

-- Exercise 4
SELECT
    c.name AS category,
    AVG(f.length) AS average_duration
FROM film AS f
JOIN film_category AS fc
    ON f.film_id = fc.film_id
JOIN category AS c
    ON fc.category_id = c.category_id
GROUP BY c.category_id, c.name;

-- Exercise 5
SELECT
    c.name AS category,
    AVG(f.length) AS average_duration
FROM film AS f
JOIN film_category AS fc
    ON f.film_id = fc.film_id
JOIN category AS c
    ON fc.category_id = c.category_id
GROUP BY c.category_id, c.name
ORDER BY average_duration DESC;

-- Exercise 6
SELECT
    f.title,
    COUNT(r.rental_id) AS total_rentals
FROM film AS f
JOIN inventory AS i
    ON f.film_id = i.film_id
JOIN rental AS r
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY total_rentals DESC
LIMIT 10;

-- Exercise 7
SELECT
    f.title,
    i.store_id,
    COUNT(i.inventory_id) AS available_copies
FROM film AS f
JOIN inventory AS i
    ON f.film_id = i.film_id
WHERE f.title = 'ACADEMY DINOSAUR'
AND i.store_id = 1
GROUP BY f.title, i.store_id;
