/*
Please find the name of the pizzeria Dmitriy visited on January 8, 2022 
and could eat pizza for less than 800 rubles.
*/

SELECT DISTINCT pz.name 
FROM pizzeria pz
JOIN person_visits pv ON pv.pizzeria_id = pz.id
JOIN person p ON pv.person_id = p.id
JOIN menu m ON m.pizzeria_id = pz.id
WHERE p.name = 'Dmitriy' AND pv.visit_date = DATE '2022-01-08'
AND m.price < 800;