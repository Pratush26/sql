-- LIKE
--------
SELECT * FROM table_name
WHERE Country LIKE 'Spain'; -- exact match

-- %	Represents zero or more characters
-- *	Represents zero or more characters bl* -> finds bl, black, blue, and blob
-- _	Represents a single character
-- ?	Represents a single character h?t -> finds hot, hat, and hit
-- []	Represents any single character within the brackets *
-- !	Represents any character not in the brackets h[!oa]t -> finds hit, but not hot and hat
-- ^	Represents any character not in the brackets *
-- -	Represents any single character within the specified range *
-- #	Represents any single numeric character	2#5 -> finds 205, 215,
-- {}	Represents any escaped character **

SELECT * FROM table_name
WHERE Country LIKE 'a%'; -- starts with

SELECT * FROM table_name
WHERE Country LIKE 's%n'; -- starts and ends with

SELECT * FROM table_name
WHERE Country LIKE '%ai%'; -- contains

SELECT * FROM table_name
WHERE Country LIKE '%a'; -- ends with

SELECT * FROM table_name
WHERE Country LIKE 'l_nd__'; -- match exact character pattern with

SELECT * FROM table_name
WHERE Country LIKE 'a_%'; -- check at least 2 characters pattern with

SELECT * FROM table_name
WHERE Country LIKE '[bsp]%'; -- Return all customers starting with either "b", "s", or "p"

SELECT * FROM table_name
WHERE Country LIKE '[c-f]%'; -- Return all customers starting with either "c", "d", "e" or "f"