/*
Use the SQL construction from Exercise 05 and 
add a new calculated column (use column name ‘check_name’) 
with a check statement a pseudocode for this check is given below) 
in the SELECT clause.

if (person_name == 'Denis') then return true
    else return false
*/

SELECT name,
    CASE WHEN name = 'Denis' THEN true ELSE false END AS check_name
FROM (
        SELECT (
                SELECT p.name 
                FROM person p
                WHERE p.id = po.person_id) as name
        FROM person_order po
        WHERE po.order_date = '2022-01-07'
        AND (po.menu_id = 13 OR po.menu_id = 14 OR po.menu_id = 18))
        AS q;