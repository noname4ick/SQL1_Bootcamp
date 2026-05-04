-- Please write a simple SQL query that returns a list of unique person names who have placed orders at any pizzerias. The result should be sorted by person name. Please see the example below.

-- name
-- Andrey
-- Anna
-- ...

SELECT DISTINCT p.name
FROM person p
INNER JOIN person_order po ON p.id = po.person_id
ORDER BY p.name;