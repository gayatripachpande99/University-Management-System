-- Steps 12-17: NOT NULL, PRIMARY KEY, FOREIGN KEY, UNIQUE, DEFAULT, CHECK.
USE UniversityManagement;

-- Inspect constraints already defined in the table creation script.
SHOW CREATE TABLE Students;
SHOW CREATE TABLE Enrollments;
SHOW CREATE TABLE Professors;
SHOW CREATE TABLE Departments;
SHOW CREATE TABLE Grades;

-- Demonstration table for individual constraint examples.
CREATE TABLE IF NOT EXISTS ConstraintDemo (
    DemoID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(120) UNIQUE,
    Age INT CHECK (Age >= 16),
    City VARCHAR(60) DEFAULT 'Pune'
);

INSERT INTO ConstraintDemo (FullName, Email, Age)
VALUES ('Sample Student', 'sample.student@example.com', 20);

SELECT * FROM ConstraintDemo;

-- Uncomment separately to see constraint errors:
-- INSERT INTO ConstraintDemo (FullName, Email, Age)
-- VALUES (NULL, 'null-name@example.com', 20); -- NOT NULL violation
-- INSERT INTO ConstraintDemo (FullName, Email, Age)
-- VALUES ('Duplicate Email', 'sample.student@example.com', 21); -- UNIQUE violation
-- INSERT INTO ConstraintDemo (FullName, Email, Age)
-- VALUES ('Invalid Age', 'invalid-age@example.com', 12); -- CHECK violation
