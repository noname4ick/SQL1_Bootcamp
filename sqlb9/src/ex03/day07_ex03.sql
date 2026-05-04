-- Write an SQL statement to see how restaurants are grouped by visits and by orders, and joined together by restaurant name.
-- You can use the internal SQL from Exercise 02 (Restaurants by Visits and by Orders) without any restrictions on the number of rows.

-- In addition, add the following rules.

-- Compute a sum of orders and visits for the corresponding pizzeria (note that not all pizzeria keys are represented in both tables).
-- Sort the results by the total_count column in descending order and by the name column in ascending order. Take a look at the example data below.
-- name	total_count
-- Dominos	13
-- DinoPizza	9
-- ...	...

SELECT name, SUM(count) AS total_count
FROM (
    SELECT 
        pz.name,
        COUNT(*) AS count
    FROM person_order po
    JOIN menu m ON po.menu_id = m.id
    JOIN pizzeria pz ON m.pizzeria_id = pz.id
    GROUP BY pz.name

UNION ALL

    SELECT 
        pz.name,
        COUNT(*) AS count
    FROM person_visits pv
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    GROUP BY pz.name
)
GROUP BY name
ORDER BY total_count DESC, name ASC;