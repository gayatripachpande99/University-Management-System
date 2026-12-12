-- Additional practice: DELETE and maintenance queries.
USE UniversityManagement;

-- Preview before deleting.
SELECT * FROM Students WHERE StudentID = -1;

-- Example only: delete a specific test row after verifying its ID.
-- DELETE FROM Students WHERE StudentID = -1;

-- Row counts and table structure.
SELECT 'Students' AS TableName, COUNT(*) AS RowCount FROM Students
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments;

DESCRIBE Students;
DESCRIBE Courses;
DESCRIBE Enrollments;
