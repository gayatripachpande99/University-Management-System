-- Step 46: Views.
USE UniversityManagement;

CREATE OR REPLACE VIEW CS_Students AS
SELECT StudentID, FirstName, LastName, Major
FROM Students
WHERE Major = 'Computer Science';

SELECT * FROM CS_Students;
