-- Please create a functional B-Tree index named idx_person_name on the column name of the person table. The index should contain person names in upper case.


DROP INDEX IF EXISTS idx_person_name;

CREATE INDEX idx_person_name
ON person USING BTREE (UPPER(name));


-- TEST
SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT *
FROM person
WHERE UPPER(name) = 'ANNA';