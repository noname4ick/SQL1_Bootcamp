-- Please create a Database View v_price_with_discount that returns the orders of a person with person name, pizza name, real price and calculated column discount_price (with applied 10% discount and satisfying formula price - price*0.1). Please sort the result by person names and pizza names and convert the discount_price column to integer type. See a sample result below.

-- name	pizza_name	price	discount_price
-- Andrey	cheese pizza	800	720
-- Andrey	mushroom pizza	1100	990
-- ...	...     	...	...

-- DROP VIEW v_price_with_discount;

CREATE VIEW v_price_with_discount AS
SELECT p.name,m.pizza_name,m.price,CAST(m.price*.09 AS INT) AS discount_price
FROM menu m
JOIN person_order po ON po.menu_id = m.id
JOIN person p ON p.id = po.person_id
ORDER BY p.name,m.pizza_name; 

-- SELECT *
-- FROM v_price_with_discount;