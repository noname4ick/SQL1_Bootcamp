-- Please write a SQL statement to see 3 favorite restaurants by visits and by orders in a list (please add an action_type column with values 'order' or 'visit', it depends on the data from the corresponding table). Please have a look at the example data below. The result should be sorted in ascending order by the action_type column and in descending order by the count column.

-- name	        count	action_type
-- Dominos	6	order
-- ...	        ...	...
-- Dominos	7	visit
-- ...  	...     ...

SELECT name, count, action_type
FROM (
    SELECT 
        pz.name,
        COUNT(*) AS count,
        'order' AS action_type
    FROM person_order po
    JOIN menu m ON po.menu_id = m.id
    JOIN pizzeria pz ON m.pizzeria_id = pz.id
    GROUP BY pz.name
    ORDER BY count DESC
    LIMIT 3
) orders

UNION ALL

SELECT name, count, action_type
FROM (
    SELECT 
        pz.name,
        COUNT(*) AS count,
        'visit' AS action_type
    FROM person_visits pv
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
    GROUP BY pz.name
    ORDER BY count DESC
    LIMIT 3
) visits

ORDER BY action_type ASC, count DESC;