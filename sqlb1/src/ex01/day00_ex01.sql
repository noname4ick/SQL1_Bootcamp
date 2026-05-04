--psql -v ON_ERROR_STOP=1 -d sql1_db -f ex00/day00_ex00.sql

SELECT age, name  
FROM person 
WHERE gender = 'female' AND address = 'Kazan'
ORDER BY(name);
