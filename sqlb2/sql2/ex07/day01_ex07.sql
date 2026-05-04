SELECT person_order.order_date, 
(person.name || '(age:'||person.age||')') 
AS personal_information
FROM person_order
JOIN person 
ON person.id = person_order.person_id
ORDER BY order_date, personal_information;