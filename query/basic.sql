-- Database Operations
---------------------------------------
CREATE DATABASE IF NOT EXISTS db_name;

DROP DATABASE IF EXISTS db_name;

SHOW DATABASES;

-- Table Operations
---------------------------------------
USE db_name;

CREATE TABLE IF NOT EXISTS table_name (
    column_name1 datatype constraint,
    column_name2 datatype constraint,
    column_name2 datatype constraint
);

DROP TABLE IF EXISTS table_name;

SHOW TABLES;

-- Insert Operations
---------------------------------------

INSERT INTO table_name
(colname1, colname2);
VALUES
(col1_v1, col2_v1),
(col1_v2, col2_v2);

-- Update Operations
---------------------------------------
UPDATE table_name
SET col1 = val1, col2 = val2
WHERE condition;

-- Delete Operations
---------------------------------------
DELETE FROM table_name
WHERE condition;


-- Select Operations
---------------------------------------

SELECT col1, col2 FROM table_name;

SELECT * FROM table_name;

-- where
--------
SELECT col1, col2 FROM table_name
WHERE conditions;

-- order_by
-----------
SELECT col1, col2 FROM table_name
ORDER BY col_name(s) ASC;

SELECT col1, col2 FROM table_name
ORDER BY col_name(s) DESC;

-- pagination
-------------
SELECT col1, col2 FROM table_name
LIMIT rowCount OFFSET rowCount * pageNumber;

-- grouping
-----------
SELECT column(s)
FROM table_name
WHERE condition
GROUP BY column(s)
HAVING condition --after grouping condition
-- Aggregate Functions
-- Aggregare functions perform a calculation on a set of values, and return a single value.
COUNT( )
MAX( )
MIN( )
SUM( )
AVG( )