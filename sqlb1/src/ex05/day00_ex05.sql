/*
Write a select statement that returns the names of people 
(based on an internal query in the SELECT clause) who placed 
orders for the menu with identifiers 13, 14, and 18, and the 
date of the orders should be January 7, 2022. Be careful with 
"Denied Section" before your work.
*/

-- new
SELECT (
        SELECT name 
        FROM person p 
        WHERE p.id = po.person_id ) AS name
FROM person_order po
WHERE (po.menu_id = 13 OR po.menu_id = 14 OR po.menu_id = 18) 
AND order_date = '2022-01-07';


/* old 
SELECT p.name as name
FROM person_order po, person p
WHERE p.id = po.person_id AND 
(po.menu_id = 13 OR po.menu_id = 14 OR po.menu_id = 18)
AND order_date = '2022-01-07';
*/