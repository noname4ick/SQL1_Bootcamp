-- Write 2 SQL (DML) statements that delete all new orders from Exercise #12 based on the order date. Then delete "greek pizza" from the menu. Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07, 08, 09, 10, 11, 12, 13.

DELETE FROM person_order
WHERE order_date = DATE '2022-02-25';

DELETE FROM menu
WHERE pizza_name = 'greek pizza';