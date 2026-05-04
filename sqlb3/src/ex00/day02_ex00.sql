/*
Write a SQL statement that returns a list of pizzerias with 
the corresponding rating value that have not been visited by people.
*/

SELECT name 
FROM pizzeria
LEFT JOIN person_visits 
ON pizzeria.id = person_visits.pizzeria_id
WHERE person_visits.pizzeria_id IS NULL;

-- Left keeps on the left and match data on the right table