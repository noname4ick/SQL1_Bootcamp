/*
Please write a SQL statement that returns the missing days from January 1 
through January 10, 2022 (including all days) for visits by people with 
identifiers 1 or 2 (i.e., days missed by both). Please order by visit days in
ascending mode. The sample data with column names is shown below.
*/

SELECT d.missing_date::date AS missing_date
FROM generate_series(
    DATE '2022-01-01',
    DATE '2022-01-10',
    INTERVAL '1 day'
) AS d(missing_date)
LEFT JOIN person_visits pv
  ON pv.visit_date = d.missing_date
 AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.visit_date IS NULL
ORDER BY d.missing_date;