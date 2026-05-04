-- Find the names of all women who ordered both pepperoni and cheese pizzas 
-- (at any time and in any pizzerias). Sort the results by names in alphabetical order.
-- The sample data is shown below.


SELECT DISTINCT p.name
FROM person p
JOIN person_order po ON po.person_id = p.id
JOIN menu m ON m.id = po.menu_id
WHERE p.gender = 'female' 
AND (m.pizza_name = 'pepperoni pizza' OR m.pizza_name = 'cheese pizza')
GROUP BY p.id, p.name
HAVING SUM(CASE WHEN m.pizza_name = 'pepperoni pizza' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN m.pizza_name = 'cheese pizza' THEN 1 ELSE 0 END) > 0
ORDER BY p.name;