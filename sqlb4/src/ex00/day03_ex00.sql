/*
Please write a SQL statement that returns a list of pizza names, 
pizza prices, pizzeria names, and visit dates for Kate and for 
prices ranging from 800 to 1000 rubles. Please sort by pizza, price, 
and pizzeria name. See a sample of the data below.

pizza_name	price	pizzeria_name	visit_date
cheese pizza	950	DinoPizza	2022-01-04
pepperoni pizza	800	Best Pizza	2022-01-03
pepperoni pizza	800	DinoPizza	2022-01-04
...	        ...	...     	...
*/


SELECT m.pizza_name, m.price, pz.name AS pizzeria_name, pv.visit_date
FROM menu m
JOIN pizzeria pz ON pz.id = m.pizzeria_id
JOIN person_visits pv ON pv.pizzeria_id = pz.id
JOIN person p ON p.id = pv.person_id
WHERE p.name = 'Kate' AND m.price BETWEEN 800 AND 1000
ORDER BY m.pizza_name,m.price,pz.name;