-- LAB | SQL Joins (base de datos Sakila, MySQL)
USE sakila;

-- 1. Número de películas por categoría
SELECT c.name AS category,
       COUNT(fc.film_id) AS number_of_films
FROM category AS c
LEFT JOIN film_category AS fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
ORDER BY number_of_films DESC, category;

-- 2. ID de tienda, ciudad y país de cada tienda
SELECT s.store_id,
       ci.city,
       co.country
FROM store AS s
INNER JOIN address AS a  ON s.address_id = a.address_id
INNER JOIN city    AS ci ON a.city_id = ci.city_id
INNER JOIN country AS co ON ci.country_id = co.country_id
ORDER BY s.store_id;

-- 3. Ingresos totales de cada tienda, en dólares
-- El pago se asigna a la tienda propietaria de la copia alquilada
-- (mismo criterio que la vista sales_by_store de Sakila).
SELECT i.store_id,
       SUM(p.amount) AS total_revenue_usd
FROM payment AS p
INNER JOIN rental    AS r ON p.rental_id = r.rental_id
INNER JOIN inventory AS i ON r.inventory_id = i.inventory_id
GROUP BY i.store_id
ORDER BY i.store_id;

-- 4. Duración media de las películas por categoría (minutos)
SELECT c.name AS category,
       ROUND(AVG(f.length), 2) AS avg_length_min
FROM category AS c
INNER JOIN film_category AS fc ON c.category_id = fc.category_id
INNER JOIN film          AS f  ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
ORDER BY category;

-- BONUS

-- 5. Categorías con mayor duración media (top 5)
SELECT c.name AS category,
       ROUND(AVG(f.length), 2) AS avg_length_min
FROM category AS c
INNER JOIN film_category AS fc ON c.category_id = fc.category_id
INNER JOIN film          AS f  ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
ORDER BY avg_length_min DESC
LIMIT 5;

-- 6. Las 10 películas más alquiladas
SELECT f.title,
       COUNT(r.rental_id) AS times_rented
FROM film AS f
INNER JOIN inventory AS i ON f.film_id = i.film_id
INNER JOIN rental    AS r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY times_rented DESC, f.title
LIMIT 10;

-- 7. ¿Se puede alquilar "Academy Dinosaur" en la tienda 1?
-- Una copia está libre si no tiene ningún alquiler sin devolver.
SELECT f.title,
       i.store_id,
       i.inventory_id,
       CASE
           WHEN r.rental_id IS NULL THEN 'Available'
           ELSE 'NOT available'
       END AS availability
FROM film AS f
INNER JOIN inventory AS i ON f.film_id = i.film_id
LEFT JOIN rental AS r ON i.inventory_id = r.inventory_id
                     AND r.return_date IS NULL
WHERE f.title = 'ACADEMY DINOSAUR'
  AND i.store_id = 1
ORDER BY i.inventory_id;

-- 8. Todos los títulos y si figuran en el inventario
-- LEFT JOIN conserva las películas sin copias (salen con inventory_id NULL).
SELECT DISTINCT f.title,
       CASE
           WHEN IFNULL(i.inventory_id, 0) = 0 THEN 'NOT available'
           ELSE 'Available'
       END AS availability
FROM film AS f
LEFT JOIN inventory AS i ON f.film_id = i.film_id
ORDER BY f.title;
