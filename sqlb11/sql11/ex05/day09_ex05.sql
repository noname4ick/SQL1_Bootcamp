DROP FUNCTION IF EXISTS fnc_person_female();
DROP FUNCTION IF EXISTS fnc_person_male();

CREATE OR REPLACE FUNCTION fnc_persons(pgender varchar DEFAULT 'female')
RETURNS TABLE (
        id bigint,
        name varchar,
        age integer,
        gender varchar,
        address varchar
)
LANGUAGE SQL
AS $$
        SELECT id, name, age, gender, address
        FROM person
        WHERE gender = pgender;
$$;

select *
from fnc_persons(pgender := 'male');

select *
from fnc_persons();