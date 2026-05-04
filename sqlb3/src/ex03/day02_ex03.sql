WITH days (missing_date) AS (
        SELECT gs::date AS missing_date
        FROM generate_series(
        DATE '2022-01-01',
        DATE '2022-01-10',
        INTERVAL '1 day'
        ) AS gs
)
SELECT d.missing_date
FROM days d
LEFT JOIN person_visits pv
  ON pv.visit_date = d.missing_date
 AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.visit_date IS NULL
ORDER BY d.missing_date;