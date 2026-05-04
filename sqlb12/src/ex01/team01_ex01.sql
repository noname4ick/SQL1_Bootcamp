-- insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
-- insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

-- SELECT * FROM balance;

-- SELECT * FROM currency;

-- SELECT * FROM "user" ;

SELECT 
        COALESCE(u.name, 'not defined') AS name,
        COALESCE(u.lastname, 'not defined') AS lastname,
        c.name AS currency_name,
        b.money * c.rate_to_usd AS currecy_in_usd
FROM "user" u
FULL JOIN balance b ON b.user_id = u.id
JOIN LATERAL (
        SELECT
                cur.name,
                cur.rate_to_usd
        FROM currency cur
        WHERE cur.id = b.currency_id
        ORDER BY
                CASE
                        WHEN cur.updated <= b.updated THEN 0
                        ELSE 1
                END,
                CASE
                        WHEN cur.updated <= b.updated THEN b.updated - cur.updated 
                        ELSE cur.updated - b.updated
                END
        LIMIT 1
) c ON TRUE
ORDER BY u.name DESC, u.lastname ASC, currency_name ASC;