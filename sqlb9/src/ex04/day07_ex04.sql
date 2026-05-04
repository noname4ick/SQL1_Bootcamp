-- Please write a SQL statement that returns the person's name and the corresponding number of visits to any pizzerias if the person has visited more than 3 times (> 3). Please take a look at the sample data below.

-- name	count_of_visits
-- Dmitriy	4

SELECT p.name,
        COUNT(*) AS count_of_visits
FROM person p 
JOIN person_visits pv ON pv.person_id = p.id 
GROUP BY p.id, p.name
HAVING COUNT(*) > 3;