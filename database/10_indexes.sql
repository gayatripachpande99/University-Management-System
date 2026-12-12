-- Steps 36-39: Indexes and index inspection.
USE UniversityManagement;

-- Step 36: Create a regular index
CREATE INDEX idx_students_major ON Students(Major);

-- Step 37: Show indexes
SHOW INDEXES FROM Students;

-- Step 38: Unique index (Professors.Email is already UNIQUE).
-- This is an example on a separate column/table.
CREATE TABLE IF NOT EXISTS Alumni (
    AlumniID INT AUTO_INCREMENT PRIMARY KEY,
    Email VARCHAR(120) NOT NULL,
    FullName VARCHAR(100),
    UNIQUE KEY uq_alumni_email (Email)
);

-- Step 39: The primary key StudentID is indexed automatically.
SHOW INDEXES FROM Alumni;
