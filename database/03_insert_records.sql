-- Step 3: Insert sample records.
USE UniversityManagement;

INSERT INTO Students (FirstName, LastName, DateOfBirth, Major) VALUES
('John', 'Doe', '2000-01-15', 'Computer Science'),
('Jane', 'Smith', '1999-05-30', 'Mechanical Engineering'),
('Alice', 'Johnson', '2001-07-20', 'Electrical Engineering'),
('Rahul', 'Patil', '2002-03-12', 'Computer Science'),
('Priya', 'Sharma', '2001-11-08', 'Data Science');

INSERT INTO Courses (CourseName) VALUES
('Database Management Systems'),
('Computer Networks'),
('Artificial Intelligence'),
('Operating Systems'),
('Data Analytics');

INSERT INTO Professors (FirstName, LastName, Email) VALUES
('Amit', 'Kulkarni', 'amit.kulkarni@university.example'),
('Neha', 'Deshmukh', 'neha.deshmukh@university.example'),
('Ravi', 'Joshi', 'ravi.joshi@university.example');

INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'),
('Mechanical Engineering'),
('Electrical Engineering'),
('Data Science');

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, '2026-07-01'),
(1, 3, '2026-07-01'),
(2, 2, '2026-07-02'),
(3, 1, '2026-07-02'),
(4, 3, '2026-07-03'),
(5, 5, '2026-07-03');

INSERT INTO Grades (EnrollmentID, Grade) VALUES
(1, 'A'),
(2, 'B'),
(3, 'A'),
(4, 'B'),
(5, 'A'),
(6, 'A');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
