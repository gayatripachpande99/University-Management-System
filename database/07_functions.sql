-- Steps 24-26: String, numeric and date functions.
USE UniversityManagement;

-- Step 24: String functions
SELECT UPPER(FirstName) AS UpperFirstName,
       LOWER(LastName) AS LowerLastName,
       CONCAT(FirstName, ' ', LastName) AS FullName,
       LENGTH(FirstName) AS FirstNameLength
FROM Students;

-- Step 25: Numeric functions
SELECT AVG(StudentID) AS AverageID,
       MAX(StudentID) AS MaximumID,
       MIN(StudentID) AS MinimumID,
       ROUND(AVG(StudentID), 2) AS RoundedAverage
FROM Students;

-- Step 26: Date functions
SELECT FirstName, DateOfBirth,
       YEAR(DateOfBirth) AS BirthYear,
       MONTH(DateOfBirth) AS BirthMonth,
       DATEDIFF(CURDATE(), DateOfBirth) AS DaysSinceBirth
FROM Students;
