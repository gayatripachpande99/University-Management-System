-- Step 49: Transactions.
USE UniversityManagement;

-- Demonstration: use a transaction to make a controlled update.
START TRANSACTION;

UPDATE Students
SET Major = 'Data Science'
WHERE StudentID = 2;

-- Inspect the change before deciding.
SELECT * FROM Students WHERE StudentID = 2;

-- Choose ONE:
COMMIT;
-- ROLLBACK;
