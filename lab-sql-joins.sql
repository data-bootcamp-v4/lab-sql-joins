 USE sakila;

SHOW TABLES;

SELECT
    c.name,
    COUNT(fc.film_id) AS film_count
FROM category AS c
JOIN film_category AS fc
    ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name;

SELECT
    s.store_id,
    SUM(p.amount) AS total_revenue
FROM store AS s
JOIN staff AS st
    ON s.store_id = st.store_id
JOIN payment AS p
    ON st.staff_id = p.staff_id
GROUP BY s.store_id;

SELECT
    c.name,
    AVG(f.length) AS average_running_time
FROM category AS c
JOIN film_category AS fc
    ON c.category_id = fc.category_id
JOIN film AS f
    ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name;

SELECT
    c.name,
    AVG(f.length) AS average_running_time
FROM category AS c
JOIN film_category AS fc
    ON c.category_id = fc.category_id
JOIN film AS f
    ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
ORDER BY average_running_time DESC
LIMIT 1;

SELECT
    f.title,
    COUNT(r.rental_id) AS rental_count
FROM film AS f
JOIN inventory AS i
    ON f.film_id = i.film_id
JOIN rental AS r
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 10;


