-- Let's refresh the data in our Materialized View mv_dmitriy_visits_and_eats from Exercise #06. Before this action, please create another Dmitriy visit that satisfies the SQL clause of the Materialized View except pizzeria, which we can see in a result from Exercise #06. After adding a new visit, please update a data state for mv_dmitriy_visits_and_eats.

WITH d AS (
    SELECT id AS person_id
    FROM person
    WHERE name = 'Dmitriy'
),
candidate AS (
    SELECT pz.id AS pizzeria_id
    FROM pizzeria pz
    JOIN menu m
      ON m.pizzeria_id = pz.id
     AND m.price < 800
    LEFT JOIN mv_dmitriy_visits_and_eats mv
      ON mv.pizzeria_name = pz.name
    WHERE mv.pizzeria_name IS NULL
    ORDER BY pz.id
    LIMIT 1
)
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
SELECT DEFAULT, d.person_id, candidate.pizzeria_id, DATE '2022-01-08'
FROM d, candidate;

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;