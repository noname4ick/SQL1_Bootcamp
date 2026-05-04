/*
Find all menu identifiers that are not ordered by anyone. 
The result should be sorted by identifier. The sample output is shown below.

menu_id
5
10
...
*/

SELECT m.id AS menu_id
FROM menu m
LEFT JOIN person_order po ON m.id = po.menu_id
WHERE po.menu_id IS NULL
ORDER BY m.id;