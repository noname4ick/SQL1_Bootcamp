CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
RETURNS TABLE (fibonacci integer)
AS $$
DECLARE
    a integer := 0;
    b integer := 1;
    temp integer;
BEGIN
    WHILE a < pstop LOOP
        fibonacci := a;
        RETURN NEXT;

        temp := a + b;
        a := b;
        b := temp;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

select * from fnc_fibonacci(100);
select * from fnc_fibonacci();