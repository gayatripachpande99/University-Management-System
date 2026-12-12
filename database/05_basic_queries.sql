-- Steps 4-11: comments, SELECT, DISTINCT, WHERE, data types,
-- LIMIT, aliases and AUTO_INCREMENT.
USE UniversityManagement;

-- Step 4: SQL comment example
-- This is a single-line comment.
 /* This is a multi-line comment. */

-- Step 5: SELECT
SELECT * FROM Students;
SELECT FirstName, LastName, Major FROM Students;

-- Step 6: DISTINCT
SELECT DISTINCT Major FROM Students;

-- Step 7: WHERE
SELECT * FROM Students
WHERE Major = 'Computer Science';

-- Step 8: Data types are defined in CREATE TABLE statements.
DESCRIBE Students;

-- Step 9: LIMIT
SELECT * FROM Students LIMIT 2;

-- Step 10: Column aliases
SELECT FirstName AS `First Name`,
       LastName AS `Last Name`
FROM Students;

-- Step 11: AUTO_INCREMENT values
SELECT StudentID, FirstName, LastName FROM Students;
