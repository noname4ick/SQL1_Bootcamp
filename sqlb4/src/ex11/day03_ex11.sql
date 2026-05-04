-- Please change the price of "greek pizza" to -10% of the current value. Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07, 08, 09, and 10.


-- SELECT price
-- FROM menu
-- WHERE pizza_name = 'greek pizza';

UPDATE menu
SET price = price*0.9
WHERE pizza_name = 'greek pizza';

-- SELECT price
-- FROM menu
-- WHERE pizza_name = 'greek pizza';