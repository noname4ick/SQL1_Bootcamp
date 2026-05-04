-- Identify pizzerias that were visited more frequently by either females or males. 
-- When using set operations (UNION ALL, EXCEPT ALL, or INTERSECT ALL), 
-- retain duplicate rows. Sort the results by pizzeria name. 
-- Sample output is provided below.

-- pizzeria_name
-- Best Pizza
-- Dominos

SELECT DISTINCT pizzeria_name
FROM (
    (SELECT pz.name AS pizzeria_name
     FROM person_visits pv
     JOIN person p    ON p.id = pv.person_id
     JOIN pizzeria pz ON pz.id = pv.pizzeria_id
     WHERE p.gender = 'female'
     EXCEPT ALL
     SELECT pz.name
     FROM person_visits pv
     JOIN person p    ON p.id = pv.person_id
     JOIN pizzeria pz ON pz.id = pv.pizzeria_id
     WHERE p.gender = 'male')
     
    UNION ALL
    
    (SELECT pz.name AS pizzeria_name
     FROM person_visits pv
     JOIN person p    ON p.id = pv.person_id
     JOIN pizzeria pz ON pz.id = pv.pizzeria_id
     WHERE p.gender = 'male'
     EXCEPT ALL
     SELECT pz.name
     FROM person_visits pv
     JOIN person p    ON p.id = pv.person_id
     JOIN pizzeria pz ON pz.id = pv.pizzeria_id
     WHERE p.gender = 'female')
) t
ORDER BY pizzeria_name;