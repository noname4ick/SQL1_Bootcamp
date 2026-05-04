-- Add a new pizza named "sicilian pizza"(with an ID calculated as "maximum existing ID + 1") priced at 900 rubles in the "Dominos" restaurant (use a subquery to retrieve the pizzeria's identifier). Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07.

INSERT INTO menu (id,pizzeria_id,pizza_name,price)
VALUES((SELECT max(id) AS max_id
        FROM menu)+1,
        (SELECT id
        FROM pizzeria
        WHERE name = 'Dominos'),
        'sicilian pizza',900);

-- SELECT *
-- FROM menu