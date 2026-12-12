-- Steps 40-44: Create users, show users, grant, inspect and revoke.
-- Run these statements using an account with sufficient privileges.
-- Replace the example password before using outside a local practice DB.
USE UniversityManagement;

-- Step 40: Create a least-privilege application user.
CREATE USER IF NOT EXISTS 'university_reader'@'localhost'
IDENTIFIED BY 'ChangeThis_StrongPassword_123!';

-- Step 41: Show database accounts (requires suitable privileges).
SELECT User, Host FROM mysql.user;

-- Step 42: Grant read-only access to this database.
GRANT SELECT ON UniversityManagement.* TO 'university_reader'@'localhost';

-- Step 43: Inspect granted privileges.
SHOW GRANTS FOR 'university_reader'@'localhost';

-- Step 44: Revoke access (run only when you want to remove the permission).
-- REVOKE SELECT ON UniversityManagement.* FROM 'university_reader'@'localhost';
