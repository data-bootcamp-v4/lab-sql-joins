USE sakila;

-- 1. Number of films per category
SELECT
    c.category_id,
    c.name AS category,
    COUNT(fc.film_id) AS film_count
FROM category AS c
LEFT JOIN film_category AS fc
    ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
ORDER BY film_count DESC;

-- 2. Store ID, city and country for each store
SELECT
	s.store_id,
	ci.city AS city,
	co.country AS country
FROM store AS s
LEFT JOIN address AS a
	ON s.address_id = a.address_id
LEFT JOIN city AS ci
	ON a.city_id = ci.city_id
LEFT JOIN country AS co
	ON ci.country_id = co.country_id
ORDER BY s.store_id;

-- 3. Total revenue per store (in dollars)
SELECT
    st.store_id,
    ROUND(SUM(p.amount), 2) AS total_revenue
FROM payment AS p
JOIN staff AS st
    ON p.staff_id = st.staff_id
GROUP BY st.store_id
ORDER BY st.store_id;

-- 4. Average film length per category
SELECT
    c.category_id,
    c.name AS category,
    ROUND(AVG(f.length), 2) AS average_length
FROM category AS c
LEFT JOIN film_category AS fc
    ON fc.category_id = c.category_id
LEFT JOIN film AS f
    ON f.film_id = fc.film_id
GROUP BY c.category_id, c.name
ORDER BY average_length DESC;

-- 5. Categories with the longest average film length
-- Interpretation: top 3 categories by average length
SELECT
    c.category_id,
    c.name AS category,
    ROUND(AVG(f.length), 2) AS average_length
FROM category AS c
LEFT JOIN film_category AS fc
    ON fc.category_id = c.category_id
LEFT JOIN film AS f
    ON f.film_id = fc.film_id
GROUP BY c.category_id, c.name
ORDER BY average_length DESC
LIMIT 3;

-- 6. Top 10 most rented films
-- Note: ties at position 10; tie-break by title
SELECT
    f.film_id,
    f.title AS film_title,
    COUNT(r.rental_id) AS rental_count
FROM film AS f
LEFT JOIN inventory AS i
    ON i.film_id = f.film_id
LEFT JOIN rental AS r
    ON r.inventory_id = i.inventory_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC, f.title
LIMIT 10;

-- 7. Can "Academy Dinosaur" be rented from store 1?
-- Interpretation: are there copies of the film in store 1's inventory?
SELECT
    COUNT(i.inventory_id) AS copies_in_store_1
FROM inventory AS i
JOIN film AS f
    ON f.film_id = i.film_id
WHERE f.title = 'ACADEMY DINOSAUR'
  AND i.store_id = 1;

-- 8. All films with their availability status in the inventory
-- 'Available' = at least one copy in inventory; 'NOT available' = no copies
-- (IFNULL not needed: checking IS NULL inside CASE is enough)
SELECT DISTINCT
    f.film_id,
    f.title,
    CASE
        WHEN i.inventory_id IS NULL THEN 'NOT available'
        ELSE 'Available'
    END AS availability
FROM film AS f
LEFT JOIN inventory AS i
    ON f.film_id = i.film_id
ORDER BY f.title;