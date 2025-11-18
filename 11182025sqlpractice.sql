-- examples in sakila
-- order by two columns
SELECT film_id, title, length 
FROM film
ORDER BY length DESC, film_id;

SELECT first_name, last_name
FROM actor
ORDER BY last_name, first_name DESC;

-- simple where
SELECT film_id, title, rating 
FROM film
WHERE rating = "PG";

-- BETWEEN to specify a range of values for length
SELECT film_id, title, length 
FROM film 
WHERE length BETWEEN 89 AND 91 
ORDER BY title; 

-- ends with theory
SELECT film_id, title, rating 
FROM film 
WHERE title LIKE "Theory%"; 

-- starts with theory
SELECT film_id, title, rating 
FROM film 
WHERE title LIKE "%Theory"; 

-- picks up both first and last
SELECT film_id, title, rating 
FROM film 
WHERE title LIKE "%Theory%"; 

-- distinct rental rates query
SELECT distinct(rental_rate)
FROM film;

 /* hi 
 hi hi */

-- Aggregate Functions

-- AVG()
SELECT AVG(rental_rate)
FROM film
WHERE rating = "G";

-- GROUP BY clause
-- SYNTAX
/* 
SELECT column1, column2, etc 
FROM table_name 
WHERE condition 
GROUP BY column_name(s) 
ORDER BY column_name(s); 
*/
-- QUERY:  How many movies are available broken down by rating (G, PG, PG-13, etc)?
SELECT rating, COUNT(*) 
FROM film 
GROUP BY rating;

-- you can rename a column by using as
SELECT rating, COUNT(*) as numberOfFilms
FROM film 
GROUP BY rating;

-- HAVING 
SELECT rating, COUNT(*)  
FROM film 
GROUP BY rating 
HAVING COUNT(*) >= 200 
ORDER BY rating;
