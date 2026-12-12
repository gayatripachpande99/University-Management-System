-- Steps 47-48: Regular expressions and full-text search.
USE UniversityManagement;

-- Step 47: REGEXP
SELECT * FROM Students
WHERE FirstName REGEXP '^A';

-- Step 48: FULLTEXT search
CREATE TABLE IF NOT EXISTS Articles (
    ArticleID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200),
    Content TEXT,
    FULLTEXT KEY ft_title_content (Title, Content)
);

INSERT INTO Articles (Title, Content) VALUES
('MySQL Tutorial', 'This is a tutorial on MySQL database management.'),
('University Database', 'Students enroll in courses offered by departments.')
ON DUPLICATE KEY UPDATE Content = VALUES(Content);

SELECT * FROM Articles
WHERE MATCH(Title, Content) AGAINST ('MySQL' IN NATURAL LANGUAGE MODE);
