SELECT po.order_date, 
(p.name || '(age:'||p.age||')') 
AS personal_information
FROM person_order AS po
NATURAL JOIN (SELECT id AS person_id,name,age FROM person) AS p
ORDER BY po.order_date, personal_information;