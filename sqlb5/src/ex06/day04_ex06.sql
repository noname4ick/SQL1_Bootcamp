-- Please create a Materialized View mv_dmitriy_visits_and_eats (with data included) based on the SQL statement that finds the name of the pizzeria where Dmitriy visited on January 8, 2022 and could eat pizzas for less than 800 rubles (this SQL can be found in the Project SQLB3_Retrieving data, Exercise #07).

-- To check yourself, you can write SQL to the Materialized View mv_dmitriy_visits_and_eats and compare the results with your previous query.

CREATE Materialized VIEW mv_dmitriy_visits_and_eats AS
SELECT DISTINCT pz.name 
FROM pizzeria pz
JOIN person_visits pv ON pv.pizzeria_id = pz.id
JOIN person p ON pv.person_id = p.id
JOIN menu m ON m.pizzeria_id = pz.id
WHERE p.name = 'Dmitriy' AND pv.visit_date = DATE '2022-01-08'
AND m.price < 800;

-- SELECT *
-- FROM mv_dmitriy_visits_and_eats;