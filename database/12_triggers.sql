-- Step 45: Trigger example.
USE UniversityManagement;

CREATE TABLE IF NOT EXISTS StudentAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    ActionText VARCHAR(50) NOT NULL,
    ActionTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TRIGGER IF EXISTS before_student_insert;

DELIMITER //
CREATE TRIGGER before_student_insert
BEFORE INSERT ON Students
FOR EACH ROW
BEGIN
    SET NEW.FirstName = TRIM(NEW.FirstName);
    SET NEW.LastName = TRIM(NEW.LastName);
END//
DELIMITER ;

DROP TRIGGER IF EXISTS after_student_insert;

DELIMITER //
CREATE TRIGGER after_student_insert
AFTER INSERT ON Students
FOR EACH ROW
BEGIN
    INSERT INTO StudentAudit (StudentID, ActionText)
    VALUES (NEW.StudentID, 'STUDENT INSERTED');
END//
DELIMITER ;

-- Test with a new student, then inspect the audit table.
-- INSERT INTO Students (FirstName, LastName, DateOfBirth, Major)
-- VALUES ('  Test ', ' Student ', '2002-01-01', 'Computer Science');
-- SELECT * FROM StudentAudit;
