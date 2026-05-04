-- Before proceeding, please write an SQL statement that returns pizzas and the corresponding pizzeria names. See the example result below (no sorting required).

-- pizza_name	pizzeria_name
-- cheese pizza	Pizza Hut
-- ...  	...

SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT m.pizza_name, pz.name AS pizzeria_name
FROM menu m
JOIN pizzeria pz ON pz.id = m.pizzeria_id;