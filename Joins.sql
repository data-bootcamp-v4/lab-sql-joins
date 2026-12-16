USE sakila;

SELECT
    c.name AS category,
    COUNT(fc.film_id) AS total_films
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY total_films DESC;

SELECT
    s.store_id,
    ci.city,
    co.country
FROM store s
JOIN address a
    ON s.address_id = a.address_id
JOIN city ci
    ON a.city_id = ci.city_id
JOIN country co
    ON ci.country_id = co.country_id;

SELECT
    s.store_id,
    SUM(p.amount) AS total_revenue
FROM payment p
JOIN rental r
    ON p.rental_id = r.rental_id
JOIN inventory i
    ON r.inventory_id = i.inventory_id
JOIN store s
    ON i.store_id = s.store_id
GROUP BY s.store_id
ORDER BY total_revenue DESC;

SELECT
    c.name AS category,
    ROUND(AVG(f.length), 2) AS average_running_time
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY average_running_time DESC;

SELECT
    c.name AS category,
    ROUND(AVG(f.length), 2) AS average_running_time
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY average_running_time DESC
LIMIT 5;

SELECT
    f.title,
    COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i
    ON f.film_id = i.film_id
JOIN rental r
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 10;

SELECT
    f.title,
    i.store_id,
    i.inventory_id
FROM film f
JOIN inventory i
    ON f.film_id = i.film_id
WHERE f.title = 'Academy Dinosaur'
AND i.store_id = 1;

SELECT
    f.title,
    i.store_id,
    i.inventory_id,
    CASE
        WHEN r.rental_id IS NULL THEN 'Available'
        ELSE 'Currently rented'
    END AS rental_status
FROM film f
JOIN inventory i
    ON f.film_id = i.film_id
LEFT JOIN rental r
    ON i.inventory_id = r.inventory_id
    AND r.return_date IS NULL
WHERE f.title = 'Academy Dinosaur'
AND i.store_id = 1;

SELECT DISTINCT
    f.title,
    CASE
        WHEN IFNULL(i.inventory_id, 0) = 0
            THEN 'NOT available'
        ELSE 'Available'
    END AS availability_status
FROM film f
LEFT JOIN inventory i
    ON f.film_id = i.film_id
ORDER BY f.title;
