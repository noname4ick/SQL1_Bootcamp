/*
Please find the names of all men from Moscow or Samara who 
order either pepperoni or mushroom pizza (or both). Sort the results 
by names in reverse alphabetical order. The sample output is shown below.
*/

SELECT DISTINCT p.name
FROM person p
JOIN person_order po ON po.person_id = p.id
JOIN menu m ON m.id = po.menu_id
WHERE p.gender = 'male' 
AND (p.address = 'Moscow' OR p.address = 'Samara') 
AND (m.pizza_name = 'pepperoni pizza' OR m.pizza_name = 'mushroom pizza')
ORDER BY p.name DESC;