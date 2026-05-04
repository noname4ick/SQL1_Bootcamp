-- Please register new orders from Denis and Irina on February 24, 2022, for the new menu item "sicilian pizza." Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07, 08, 09.

INSERT INTO person_order(id,person_id,menu_id,order_date)
VALUES(
        ((SELECT max(id) AS max_id
        FROM person_order)+1),
        (SELECT id 
        FROM person
        WHERE name = 'Denis'),
        (SELECT id
        FROM menu
        WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24'
),(
        ((SELECT max(id) AS max_id
        FROM person_order)+2),
        (SELECT id 
        FROM person
        WHERE name = 'Irina'),
        (SELECT id
        FROM menu
        WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24'
);