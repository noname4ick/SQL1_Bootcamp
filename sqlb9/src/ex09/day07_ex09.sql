-- Please write a SQL statement that returns aggregated information by

-- person's address,
-- the result of "Maximum Age - (Minimum Age / Maximum Age)" presented as a formula column,
-- average age per address
-- the result of comparison between formula and average columns (in other words, if formula is greater than average, then True, otherwise False value).
-- The result should be sorted by address column. Please take a look at the example of output data below.

-- address	formula	average	comparison
-- Kazan	44.71	30.33	true
-- Moscow	20.24	18.5	true
-- ...	        ...	...     ...

SELECT
    address,
    ROUND(MAX(age) - MIN(age)::numeric / MAX(age), 2) AS formula,
    ROUND(AVG(age), 2) AS average,
    (MAX(age) - MIN(age)::numeric / MAX(age)) > AVG(age) AS comparison
FROM person
GROUP BY address
ORDER BY address;