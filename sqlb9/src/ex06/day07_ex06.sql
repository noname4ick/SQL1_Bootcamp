-- Please write a SQL statement that returns
-- the number of orders,
-- the average price,
-- the maximum price
-- and the minimum price for pizzas sold by each pizzeria restaurant. The result should be sorted by pizzeria name. See the sample data below. Round the average price to 2 floating numbers.
-- name	        count_of_orders	average_price	max_price	min_price
-- Best Pizza	5	        780     	850     	700
-- DinoPizza	5	        880	        1000	        800

SELECT p.name,
        COUNT(*) AS count_of_orders,
        ROUND(AVG(m.price),2) AS average_price,
        MAX(m.price) AS max_price,
        MIN(m.price) AS min_price
        FROM pizzeria p 
        INNER JOIN menu m ON m.pizzeria_id = p.id
        INNER JOIN person_order po ON po.menu_id = m.id
        GROUP BY p.id, p.name
        ORDER BY p.name;