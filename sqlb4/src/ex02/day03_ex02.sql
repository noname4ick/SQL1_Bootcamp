/*
Please use the SQL statement from Exercise #01 and display 
the names of pizzas from the pizzeria that no one has ordered, 
including the corresponding prices. 
The result should be sorted by pizza name and price. 
The sample output data is shown below.


pizza_name	price	pizzeria_name
cheese pizza	700	Papa Johns
cheese pizza	780	DoDo Pizza
...	...	...
*/

SELECT m.pizza_name, m.price, pz.name AS pizzeria_name
FROM menu m
JOIN pizzeria pz ON pz.id = m.pizzeria_id
LEFT JOIN person_order po ON m.id = po.menu_id
WHERE po.menu_id IS NULL
ORDER BY m.pizza_name,m.price;