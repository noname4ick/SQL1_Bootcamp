-- Write an SQL statement that returns a list of pizzerias that Andrey visited but did not order from. Please order by the name of the pizzeria. The sample data is shown below.

-- pizzeria_name
-- Pizza Hut

SELECT pz.name AS pizzeria_name
FROM pizzeria pz
JOIN person_visits pv ON pv.pizzeria_id = pz.id
JOIN person p ON p.id = pv.person_id
WHERE p.name = 'Andrey'
EXCEPT
SELECT pz.name AS pizzeria_name
FROM pizzeria pz
JOIN menu m ON m.pizzeria_id = pz.id
JOIN person_order po ON m.id = po.menu_id
JOIN person p ON p.id = po.person_id
WHERE p.name = 'Andrey'
ORDER BY pizzeria_name;