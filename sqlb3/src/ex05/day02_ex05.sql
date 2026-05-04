/*
Find the names of all females over the age of 25 
and sort the result by name. The sample output is shown below.
*/

SELECT name
FROM person
WHERE gender = 'female' AND age >= 25
ORDER BY name