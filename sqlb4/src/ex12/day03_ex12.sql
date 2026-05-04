-- Don’t use window functions like ROW_NUMBER( )
-- Don’t use atomic INSERT statements |
-- Please register new orders of all persons for "greek pizza" on February 25, 2022. Important notes: this exercise may modify data. You can restore the original database schema from the Materials folder and replay the script from Exercises 07, 08, 09, 10, 11.

WITH greek AS (
    SELECT id
    FROM menu
    WHERE pizza_name = 'greek pizza'
    ORDER BY id
    LIMIT 1
),
mx AS (
    SELECT COALESCE(MAX(id), 0) AS max_id
    FROM person_order
)
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    mx.max_id + p.id        AS id,
    p.id                    AS person_id,
    greek.id                AS menu_id,
    DATE '2022-02-25'       AS order_date
FROM person p
CROSS JOIN greek
CROSS JOIN mx;