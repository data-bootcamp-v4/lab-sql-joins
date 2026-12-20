USE sakila;

SELECT 
    c.name, COUNT(fc.film_id)
FROM
    category c
        JOIN
    film_category fc ON c.category_id = fc.category_id
GROUP BY c.name;

SELECT 
    s.store_id, ci.city, co.country
FROM
    store s
        JOIN
    address a ON s.address_id = a.address_id
        JOIN
    city ci ON a.city_id = ci.city_id
        JOIN
    country co ON ci.country_id = co.country_id;

SELECT 
    s.store_id, SUM(p.amount)
FROM
    store s
        JOIN
    staff st ON s.store_id = st.store_id
        JOIN
    payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id;

SELECT 
    c.name, AVG(f.length)
FROM
    category c
        JOIN
    film_category fc ON c.category_id = fc.category_id
        JOIN
    film f ON fc.film_id = f.film_id
GROUP BY c.name;

SELECT 
    c.name, AVG(f.length)
FROM
    category c
        JOIN
    film_category fc ON c.category_id = fc.category_id
        JOIN
    film f ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY AVG(f.length) DESC;

SELECT 
    f.title, COUNT(r.rental_id)
FROM
    film f
        JOIN
    inventory i ON f.film_id = i.film_id
        JOIN
    rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY COUNT(r.rental_id) DESC
LIMIT 10;

SELECT 
    f.title, i.store_id, COUNT(i.inventory_id)
FROM
    film f
        JOIN
    inventory i ON f.film_id = i.film_id
WHERE
    f.title = 'Academy Dinosaur'
        AND i.store_id = 1
GROUP BY f.title , i.store_id;

SELECT DISTINCT
    f.title,
    CASE
        WHEN IFNULL(i.inventory_id, 0) = 0 THEN 'NOT available'
        ELSE 'Available'
    END status
FROM
    film f
        LEFT JOIN
    inventory i ON f.film_id = i.film_id;