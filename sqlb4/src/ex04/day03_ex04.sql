-- Find the union of pizzerias that have received orders exclusively from females and those that have received orders exclusively from males. In other words, identify the sets of pizzerias ordered only by females and only by males, then perform a UNION operation on these sets. Note that the term "only" applies strictly to each gender group. When using set operators (UNION, EXCEPT, INTERSECT), do not include duplicates. Sort the results by the name of the pizzeria. Sample data is provided below.

-- pizzeria_name
-- Papa Johns


WITH female_pz AS (
SELECT pz.name AS pizzeria_name
FROM pizzeria pz
JOIN menu m ON m.pizzeria_id = pz.id
JOIN person_order po ON po.menu_id = m.id
JOIN person p ON p.id = po.person_id
WHERE p.gender = 'female'
),
male_pz AS (
SELECT pz.name AS pizzeria_name
FROM pizzeria pz
JOIN menu m ON m.pizzeria_id = pz.id
JOIN person_order po ON po.menu_id = m.id
JOIN person p ON p.id = po.person_id
WHERE p.gender = 'male')


SELECT pizzeria_name
FROM(
SELECT pizzeria_name FROM male_pz
EXCEPT
SELECT pizzeria_name FROM female_pz
UNION
SELECT pizzeria_name FROM female_pz
EXCEPT
SELECT pizzeria_name FROM male_pz
) t
ORDER BY pizzeria_name;