-- Project --
/*
1] Write a SQL query to count the number of characters except for the spaces for each actor. 
Return the first 10 actors' name lengths along with their names.
2] List all Oscar awardees(Actors who received the Oscar award) with their full names and the length of their names.
3] Find the actors who have acted in the film ‘Frost Head.’
4] Pull all the films acted by the actor ‘Will Wilson.’
5] Pull all the films which were rented and return them in the month of May.
6] Pull all the films with ‘Comedy’ category. 
*/

USE MAVENMOVIES;

/* 1] Write a SQL query to count the number of characters except for the spaces for each actor.
Return the first 10 actors' name lengths along with their names. */
 
 SELECT * FROM ACTOR;
 
 SELECT LENGTH(CONCAT(FIRST_NAME ,LAST_NAME)) AS NAME_LENGTH,
        CONCAT(FIRST_NAME ,LAST_NAME) AS FULL_NAME 
 FROM ACTOR 
 LIMIT 10;
 
 /* 2] List all Oscar awardees(Actors who received the Oscar award) with their full names and the length of their names. */

SELECT * FROM ACTOR_AWARD;

SELECT CONCAT(FIRST_NAME,LAST_NAME)AS FULL_NAME,
       LENGTH(CONCAT(FIRST_NAME,LAST_NAME)) AS NAME_LENGTH,
       AWARDS
FROM ACTOR_AWARD
WHERE AWARDS = 'OSCAR';

/* 3] Find the actors who have acted in the film ‘Frost Head’.*/

SELECT * FROM ACTOR;
SELECT * FROM FILM_ACTOR; -- common column --
SELECT * FROM FILM;

SELECT ACTOR.FIRST_NAME, ACTOR.LAST_NAME, FILM.TITLE
FROM ACTOR 
INNER JOIN FILM_ACTOR ON ACTOR.ACTOR_ID = FILM_ACTOR.ACTOR_ID
INNER JOIN FILM ON FILM_ACTOR.FILM_ID = FILM.FILM_ID
WHERE FILM.TITLE = 'Frost Head';

/* 4] Pull all the films acted by the actor ‘Will Wilson.’ */

SELECT * FROM ACTOR;
SELECT * FROM FILM_ACTOR; -- commom column --
SELECT * FROM FILM;

SELECT CONCAT(ACTOR.FIRST_NAME,' ',ACTOR.LAST_NAME) AS FULL_NAME,
	   FILM.TITLE
FROM ACTOR 
INNER JOIN FILM_ACTOR ON ACTOR.ACTOR_ID = FILM_ACTOR.ACTOR_ID
INNER JOIN FILM ON FILM_ACTOR.FILM_ID = FILM.FILM_ID
WHERE CONCAT(ACTOR.FIRST_NAME,' ',ACTOR.LAST_NAME) = 'Will Wilson';

/* 5] Pull all the films which were rented and return them in the month of May.*/

SELECT * FROM FILM;
SELECT * FROM INVENTORY; -- common column --
SELECT * FROM RENTAL;

SELECT FILM.TITLE 
FROM FILM 
INNER JOIN INVENTORY ON FILM.FILM_ID = INVENTORY.FILM_ID
INNER JOIN RENTAL ON INVENTORY.INVENTORY_ID = RENTAL.INVENTORY_ID
WHERE  MONTH(RENTAL_DATE) = 5 AND MONTH(RETURN_DATE) = 5;

/* 6] Pull all the films with ‘Comedy’ category.*/

SELECT * FROM FILM;
SELECT * FROM FILM_CATEGORY; -- common column --
SELECT * FROM CATEGORY;

SELECT FILM.TITLE, CATEGORY.NAME 
FROM FILM  
INNER JOIN FILM_CATEGORY ON FILM.FILM_ID = FILM_CATEGORY.FILM_ID
INNER JOIN CATEGORY ON FILM_CATEGORY.CATEGORY_ID = CATEGORY.CATEGORY_ID
WHERE NAME = 'COMEDY';
