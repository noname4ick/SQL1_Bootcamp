#session 1
BEGIN;

#session 2
BEGIN;

#session 1
SELECT ratin FROM pizzeria WHERE name = 'Pizza Hut';

#session 2
SELECT ratin FROM pizzeria WHERE name = 'Pizza Hut';

#session 1
UPDATE pizzeria SET rating = '4' WHERE name = 'Pizza Hut';

#session 2
UPDATE pizzeria SET rating = '3.6' WHERE name = 'Pizza Hut';

#session 1
COMMIT;

#session 2
COMMIT;

#session 1
SELECT ratin FROM pizzeria WHERE name = 'Pizza Hut';

#session 2
SELECT ratin FROM pizzeria WHERE name = 'Pizza Hut';
