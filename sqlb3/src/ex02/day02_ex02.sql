/*
Please write an SQL statement that will return the entire list of names of 
people who visited (or did not visit) pizzerias during the period from January 1 to 
January 3, 2022 on one side and the entire list of names of pizzerias that were visited 
(or did not visit) on the other side. The data sample with the required column names 
is shown below. Please note the replacement value '-' for NULL values in the columns 
person_name and pizzeria_name. Please also add the order for all 3 columns.
*/
/*
person_name	visit_date	pizzeria_name
-	        null    	DinoPizza
-	        null    	DoDo Pizza
Andrey	        2022-01-01     	Dominos
Andrey	        2022-01-02     	Pizza Hut
Anna	        2022-01-01     	Pizza Hut
Denis	        null    	-
Dmitriy	        null    	-
*/

SELECT
    COALESCE(p.name, '-') AS person_name,
    v.visit_date,
    COALESCE(z.name, '-') AS pizzeria_name
FROM (
    SELECT person_id, pizzeria_id, visit_date
    FROM person_visits
    WHERE visit_date BETWEEN DATE '2022-01-01' AND DATE '2022-01-03'
) AS v
FULL JOIN person   AS p ON p.id = v.person_id
FULL JOIN pizzeria AS z ON z.id = v.pizzeria_id
ORDER BY person_name, pizzeria_name, v.visit_date;

