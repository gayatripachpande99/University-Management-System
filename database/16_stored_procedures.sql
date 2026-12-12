-- Step 52: Stored procedures.
USE UniversityManagement;

DROP PROCEDURE IF EXISTS GetStudentsByMajor;

DELIMITER //
CREATE PROCEDURE GetStudentsByMajor(IN p_MajorName VARCHAR(100))
BEGIN
    SELECT StudentID, FirstName, LastName, DateOfBirth, Major
    FROM Students
    WHERE Major = p_MajorName
    ORDER BY LastName, FirstName;
END//
DELIMITER ;

-- Call the procedure:
CALL GetStudentsByMajor('Computer Science');
