-- Write a SQL statement that returns the orders with actual price and price 
-- with discount applied for each person in the corresponding pizzeria restaurant, 
-- sorted by person name and pizza name. Please see the sample data below.

-- name		pizza_name		price	discount_price	pizzeria_name
-- Andrey	cheese pizza	800		624				Dominos
-- Andrey	mushroom pizza	1100	858				Dominos
-- ...		...		...		...		...


SELECT p.name, 
m.pizza_name, 
m.price, 
m.price - m.price * pd.discount / 100 AS discount_price, 
pz.name
FROM menu m
INNER JOIN pizzeria pz 
ON pz.id = m.pizzeria_id
INNER JOIN person_order po 
ON po.menu_id = m.id
INNER JOIN person p 
ON po.person_id = p.id
INNER JOIN person_discounts pd 
ON pd.person_id = po.person_id
AND pd.pizzeria_id = m.pizzeria_id
ORDER BY 1,2;
