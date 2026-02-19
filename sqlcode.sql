SELECT * FROM actor;

SELECT 
first_name, 
last_name 
FROM actor;

SELECT DISTINCT first_name
FROM actor;


SELECT * 
FROM actor
WHERE first_name  LIKE 'J___';

SELECT *
FROM address
WHERE city_id > 200
AND city_id < 400;

SELECT customer_id, 
AVG(amount) as Average_Amount,
MAX(amount) as Maximum,
MIN(amount) as Minimum,
COUNT(amount) as Count
FROM payment
GROUP BY customer_id;

SELECT * FROM rental
ORDER BY customer_id, inventory_id
LIMIT 14, 2;


SELECT *
FROM customer c
INNER JOIN country coun
	ON c.customer_id = coun.country_id
;

SELECT * 
FROM customer cus
LEFT JOIN country cou
	ON cus.customer_id = cou.country_id
;

SELECT * 
FROM actor as a
INNER JOIN film_actor as fc
	ON a.actor_id = fc.actor_id
;

SELECT fa.film_id, fm.title as Title, 
		fm.description as Description, 
		fm.release_year as Release_Year
FROM film_actor as fa
INNER JOIN film as fm
	ON fa.film_id = fm.film_id
GROUP BY fa.film_id;

SELECT 
MAX(Num_Movies) as num_max,
MIN(Num_Movies) as num_min
FROM (
SELECT actor_id,
COUNT(actor_id) as Num_Movies
FROM film_actor
GROUP BY actor_id)t;

SELECT actor_id,
COUNT(actor_id) as Num_Movies
FROM film_actor
GROUP BY actor_id;	

SELECT act.first_name, act.last_name, ma.Num_Movies
FROM (SELECT actor_id,
COUNT(actor_id) as Num_Movies
FROM film_actor
GROUP BY actor_id) as ma
LEFT JOIN actor as act
ON ma.actor_id = act.actor_id;

SELECT * FROM (
	SELECT act.first_name, act.last_name, ma.Num_Movies
	FROM (SELECT actor_id,
	COUNT(actor_id) as Num_Movies
	FROM film_actor
	GROUP BY actor_id) as ma
	LEFT JOIN actor as act
	ON ma.actor_id = act.actor_id)derived
WHERE Num_Movies > 20;

SELECT * FROM customer;

SELECT rental_id, amount, 'cheap' as Rate
FROM payment
WHERE amount < 1.00
UNION
SELECT rental_id, amount, 'expensive' as Ratee2
FROM payment
WHERE amount > 2.00;


SELECT Rate,
COUNT(Rate) as Rentals
FROM (
	SELECT rental_id, amount, 'cheap' as Rate
	FROM payment
	WHERE amount < 1.00
	UNION
	SELECT rental_id, amount, 'expensive' as Ratee2
	FROM payment
	WHERE amount > 2.00)derived
GROUP BY Rate;

SELECT * FROM customer;

SELECT first_name, last_name, create_date,
CONCAT(first_name,' ',last_name) as Full_name,
SUBSTRING(create_date, 1, 4) as Year,
SUBSTRING(create_date, 6, 2) as Month,
SUBSTRING(create_date, 9, 2) as Day,
SUBSTRING(create_date, 12, 2) as Hour,
SUBSTRING(create_date, 15, 2) as Minute,
SUBSTRING(create_date, 18, 2) as Second
FROM customer;


SELECT rental_id, amount,
CASE
	WHEN amount > 5.00 THEN 'Expensive'
    WHEN amount < 2.00 THEN 'Cheap'
    WHEN amount BETWEEN 2.00 AND 5.00 THEN 'Affordable'
END AS Rates
FROM payment
ORDER BY Rates DESC;

SELECT Rates,
COUNT(Rates) as Rental_Count
FROM (
	SELECT rental_id, amount,
	CASE
		WHEN amount > 5.00 THEN 'Expensive'
		WHEN amount < 2.00 THEN 'Cheap'
		WHEN amount BETWEEN 2.00 AND 5.00 THEN 'Affordable'
	END AS Rates
	FROM payment
	ORDER BY Rates DESC)derived
GROUP BY Rates;

SELECT payment_id, amount,
CASE
	WHEN payment_id BETWEEN 1 AND 10 THEN '1-10'
    WHEN payment_id BETWEEN 11 AND 21 THEN '11-21'
END AS payment_range
FROM payment
WHERE payment_id < 22;

SELECT payment_range,
AVG(amount) as Average
FROM (
		SELECT payment_id, amount,
		CASE
			WHEN payment_id BETWEEN 1 AND 10 THEN '1-10'
			WHEN payment_id BETWEEN 11 AND 21 THEN '11-21'
		END AS payment_range
		FROM payment
		WHERE payment_id < 22)derived
GROUP BY payment_range;

SELECT actor_id, fa.film_id, title, release_year 
FROM film_actor fa
JOIN film f
ON fa.film_id = f.film_id;

SELECT a.actor_id, film_id, title, release_year, first_name, last_name
FROM (
SELECT actor_id, fa.film_id, title, release_year 
FROM film_actor fa
JOIN film f
ON fa.film_id = f.film_id)dt
JOIN actor a 
ON dt.actor_id = a.actor_id;

SELECT actor_id, first_name, last_name,
COUNT(title) AS Num_of_Movies,
DENSE_RANK() OVER(ORDER BY COUNT(title) DESC) AS Actor_Ranking
FROM (
	SELECT a.actor_id, film_id, title, release_year, first_name, last_name
	FROM (
	SELECT actor_id, fa.film_id, title, release_year 
	FROM film_actor fa
	JOIN film f
	ON fa.film_id = f.film_id)dt
	JOIN actor a 
	ON dt.actor_id = a.actor_id)dv
GROUP BY actor_id;

WITH CTE_TABLE AS
(
SELECT address_id, address, city_id, postal_code
FROM address
),
CTE_TABLE2 AS
(
SELECT film_id, title, description
FROM film
)

SELECT *
FROM CTE_TABLE2;

CREATE TEMPORARY TABLE TEMP_TABLE
(
first_name varchar(50),
last_name varchar(50),
age int
);

SELECT * FROM TEMP_TABLE;

INSERT INTO TEMP_TABLE
VALUES ('Uche', 'Emmanuel', 27);

SELECT * FROM TEMP_TABLE;

CREATE TEMPORARY TABLE payment_summary
SELECT payment_id, customer_id, amount
FROM payment;

SELECT * FROM payment_summary;

DELIMITER $$
CREATE PROCEDURE new_procedure2()
BEGIN
	SELECT *
	FROM payment;
	SELECT *
	FROM actor;
END $$
DELIMITER ;

CALL new_procedure;

DELIMITER $$
CREATE PROCEDURE payment_procedure(param_payment_id INT)
BEGIN
SELECT payment_id, amount, rental_id, payment_date
FROM payment
WHERE payment_id = param_payment_id;
END $$
DELIMITER ;

CALL payment_procedure(15);

DELIMITER $$
CREATE PROCEDURE view_country()
BEGIN 
	SELECT * 
	FROM country;
	SELECT * 
	FROM city;
END $$
DELIMITER ;

CALL view_country();

ALTER TABLE country
RENAME COLUMN Code TO CountryCode;

CREATE TABLE actor_names
(
first_name varchar(100),
last_name varchar(100)
);

SELECT * FROM actor;

DELIMITER $$
CREATE TRIGGER update_actor
	AFTER INSERT ON actor
	FOR EACH ROW
BEGIN 
	INSERT INTO actor_names(first_name, last_name)
	VALUES (NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT INTO actor(actor_id, first_name, last_name, last_update)
VALUES (203, 'Mike', 'Tyson', '2006-02-13 04:30:00'),
(202, 'Williams', 'Brian', '2006-02-13 04:30:00');

SELECT * FROM actor_names;

WITH CTE_film_record AS
(
SELECT f.film_id, title, description, release_year, length
FROM film f
JOIN film_actor fa
ON f.film_id = fa.film_id
GROUP BY film_id
)

SELECT * FROM CTE_film_record;

CREATE TEMPORARY TABLE film_table
(
SELECT f.film_id, title, description, release_year, length
FROM film f
JOIN film_actor fa
ON f.film_id = fa.film_id
GROUP BY film_id
);

SELECT * FROM film_table;

DELIMITER $$
CREATE PROCEDURE film_procedure()
BEGIN 
SELECT f.film_id, title, description, release_year, length
FROM film f
JOIN film_actor fa
ON f.film_id = fa.film_id
GROUP BY film_id;
END $$
DELIMITER ;

CALL film_procedure();

CREATE TEMPORARY TABLE CTE_Category
(
SELECT *,
CASE
	WHEN category_id > 11 THEN category_id * 2
    WHEN category_id < 11 THEN category_id * 3
    WHEN category_id = 11 THEN category_id * 1
END AS Reformed_Category
FROM film_category
);


UPDATE CTE_category
SET Reformed_Category = 30
WHERE Reformed_Category = 11;

SELECT * FROM CTE_category
WHERE Reformed_Category = 30deltia_manufacturing_events_sample;






    
    



