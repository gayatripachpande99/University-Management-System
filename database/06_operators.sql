-- Steps 18-23: AND, OR, NOT, IN, LIKE, BETWEEN.
USE UniversityManagement;

-- Step 18: AND
SELECT * FROM Students
WHERE Major = 'Computer Science'
  AND DateOfBirth >= '2000-01-01';

-- Step 19: OR
SELECT * FROM Students
WHERE Major = 'Computer Science'
   OR Major = 'Data Science';

-- Step 20: NOT
SELECT * FROM Students
WHERE NOT Major = 'Mechanical Engineering';

-- Step 21: IN
SELECT * FROM Students
WHERE Major IN ('Computer Science', 'Electrical Engineering');

-- Step 22: LIKE
SELECT * FROM Students
WHERE FirstName LIKE 'J%';

-- Step 23: BETWEEN
SELECT * FROM Students
WHERE DateOfBirth BETWEEN '2000-01-01' AND '2002-12-31';
