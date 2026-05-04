-- We know personal addresses from our data. Let's assume that this person only visits pizzerias in his city. Write a SQL statement that returns
-- the address,
-- the name of the pizzeria,
-- the count of the person's orders. The result should be sorted by address and then by restaurant name. Please take a look at the sample output data below.

-- address	name	        count_of_orders
-- Kazan	Best Pizza	4
-- Kazan	DinoPizza	4
-- ...	        ...     	...

SELECT 
    p.address,
    pz.name,
    COUNT(*) AS count_of_orders
FROM person p
INNER JOIN person_order po ON p.id = po.person_id
INNER JOIN menu m ON m.id = po.menu_id
INNER JOIN pizzeria pz ON pz.id = m.pizzeria_id
GROUP BY p.address, pz.name
ORDER BY p.address, pz.name;