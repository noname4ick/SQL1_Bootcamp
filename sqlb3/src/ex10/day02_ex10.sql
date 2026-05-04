/*
Find the names of people who live at the same address (same city). 
Make sure the result is sorted by 1st person's name, 2nd person's name, and shared address. 
The data sample is shown below. Make sure your column names match the column names below.

person_name1	person_name2	common_address
Andrey  	Anna	        Moscow
Denis	        Kate	        Kazan
Elvira	        Denis	        Kazan
...	        ...	        ...
*/

SELECT p1.name AS person_name1, p2.name AS person_name2, p2.address AS common_address
FROM person p1
JOIN person p2 ON p1.id > p2.id AND p1.address = p2.address
ORDER BY p1.name, p2.name, common_address ASC;