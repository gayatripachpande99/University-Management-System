-- Steps 31-35: INNER, LEFT, RIGHT, CROSS and FULL JOIN simulation.
USE UniversityManagement;

-- Step 31: INNER JOIN
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
INNER JOIN Courses AS c ON e.CourseID = c.CourseID;

-- Step 32: LEFT JOIN
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students AS s
LEFT JOIN Enrollments AS e ON s.StudentID = e.StudentID
LEFT JOIN Courses AS c ON e.CourseID = c.CourseID;

-- Step 33: RIGHT JOIN
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students AS s
RIGHT JOIN Enrollments AS e ON s.StudentID = e.StudentID
RIGHT JOIN Courses AS c ON e.CourseID = c.CourseID;

-- Step 34: CROSS JOIN
SELECT s.FirstName, c.CourseName
FROM Students AS s
CROSS JOIN Courses AS c;

-- Step 35: MySQL does not provide FULL OUTER JOIN directly.
-- Combine LEFT and RIGHT joins with UNION.
SELECT s.StudentID, s.FirstName, e.CourseID
FROM Students AS s
LEFT JOIN Enrollments AS e ON s.StudentID = e.StudentID
UNION
SELECT s.StudentID, s.FirstName, e.CourseID
FROM Students AS s
RIGHT JOIN Enrollments AS e ON s.StudentID = e.StudentID;
