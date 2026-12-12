-- Steps 27-30 and 50-51: aggregate functions, ORDER BY, CASE,
-- UPDATE, HAVING and GROUP BY.
USE UniversityManagement;

-- Step 27: Aggregate functions
SELECT COUNT(*) AS TotalStudents,
       COUNT(DISTINCT Major) AS DifferentMajors
FROM Students;

-- Step 28: ORDER BY
SELECT * FROM Students ORDER BY LastName ASC;

-- Step 29: CASE
SELECT StudentID, FirstName, Major,
       CASE
           WHEN Major = 'Computer Science' THEN 'CS'
           WHEN Major = 'Mechanical Engineering' THEN 'ME'
           WHEN Major = 'Electrical Engineering' THEN 'EE'
           ELSE 'OTHER'
       END AS ShortMajor
FROM Students;

-- Step 30: UPDATE (changes Rahul's major if that row exists)
UPDATE Students
SET Major = 'Data Science'
WHERE FirstName = 'Rahul' AND LastName = 'Patil';

-- Step 50: HAVING
SELECT Major, COUNT(*) AS NumberOfStudents
FROM Students
GROUP BY Major
HAVING COUNT(*) >= 1;

-- Step 51: GROUP BY
SELECT Major, COUNT(*) AS NumberOfStudents
FROM Students
GROUP BY Major;
