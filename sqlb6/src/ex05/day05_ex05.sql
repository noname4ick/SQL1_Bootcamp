-- Please create a partially unique BTree index named idx_person_order_order_date on the person_order table for the person_id and menu_id attributes with partial uniqueness for the order_date column for the date '2022-01-01'.

-- The EXPLAIN ANALYZE command should return the next pattern.

-- Index Only Scan using idx_person_order_order_date on person_order …

DROP INDEX IF EXISTS idx_person_order_order_date;

CREATE UNIQUE INDEX idx_person_order_order_date
ON person_order USING BTREE(person_id,menu_id)
WHERE order_date = DATE '2022-01-01';

SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT person_id, menu_id
FROM person_order
WHERE order_date = DATE '2022-01-01'
  AND person_id = 1
  AND menu_id = 1;

SET enable_seqscan = ON;