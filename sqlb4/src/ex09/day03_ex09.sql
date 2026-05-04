-- Please record new visits to the Domino's restaurant by Denis and Irina on February 24, 2022. Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07, 08.

INSERT INTO person_visits(id,person_id,pizzeria_id,visit_date)
VALUES(
        (SELECT max(id) AS max_id
        FROM person_visits)+1,
        (SELECT id
        FROM person
        WHERE name = 'Denis'),
        (SELECT id
        FROM pizzeria
        WHERE name = 'Dominos'),
        '2022-02-24'
),(
        (SELECT max(id) AS max_id
        FROM person_visits)+1,
        (SELECT id
        FROM person
        WHERE name = 'Irina'),
        (SELECT id
        FROM pizzeria
        WHERE name = 'Dominos'),
        '2022-02-24'
);

-- SELECT *
-- FROM person_visits
