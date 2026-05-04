-- Add a new pizza named "greek pizza" (id = 19) priced at 800 rubles to the "Dominos" restaurant (pizzeria_id = 2). Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder.

INSERT INTO menu (id, pizza_name, price, pizzeria_id)
VALUES (19, 'greek pizza', 800, 2);

-- SELECT * 
-- FROM menu
-- WHERE id = 19;