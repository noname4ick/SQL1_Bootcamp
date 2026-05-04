/*
Find all pizza names (and corresponding pizzeria names using the menu table) 
ordered by Denis or Anna. Sort a result by both columns. The sample output is shown below.

pizza_name	pizzeria_name
cheese pizza	Best Pizza
cheese pizza	Pizza Hut

*/

SELECT m.pizza_name, pz.name AS pizzeria_name
FROM menu m 
JOIN pizzeria pz ON pz.id = m.pizzeria_id
JOIN person_order po ON m.id = po.menu_id
JOIN person p ON p.id = po.person_id
WHERE p.name IN ('Denis','Anna')
ORDER BY m.pizza_name, pz.name;