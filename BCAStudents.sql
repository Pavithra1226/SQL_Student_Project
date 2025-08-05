--  STEP 1: Creating the 'Students' table (DDL)
CREATE TABLE BCAStudents (
    StudentID INT PRIMARY KEY,             -- Unique ID for each student
    FirstName VARCHAR(50),                 -- Student's first name
    LastName VARCHAR(50),                  -- Student's last name
    Age INT,                               -- Age of the student
    Gender VARCHAR(10),                    -- Gender (Male/Female/Other)
    Department VARCHAR(50)                 -- Academic department
);
-- Add a new column
ALTER TABLE BCAStudents ADD Email VARCHAR(100);
--Modify an existing column (Change the size of FirstName to 100 characters)
ALTER TABLE BCAStudents ALTER COLUMN FirstName VARCHAR(100);
--drop 
alter table BCAStudents drop column Email;
SELECT * FROM BCAStudents;
--DML (Data Manipulation Language) queries using a sample
INSERT INTO BCAStudents (StudentID, FirstName, LastName, Age, Gender, Department) VALUES
(6, 'Kavya', 'Kumar', 19, 'Male', 'Data Science'),
(7, 'Kavya', 'Sharma', 19, 'Male', 'Data Science'),
(8, 'Priya', 'Shree', 19, 'Female', 'Computer Science'),
(9, 'Priya', 'Joshi', 19, 'Male', 'Cybersecurity'),
(10, 'Rahul', 'Singh', 23, 'Male', 'Computer Applications'),
(11, 'Priya', 'Mishra', 24, 'Male', 'Information Technology'),
(12, 'Nithya', 'Joshi', 21, 'Female', 'Computer Applications'),
(13, 'Vikram', 'Joshi', 20, 'Male', 'Cybersecurity'),
(14, 'Manoj', 'R', 24, 'Female', 'Computer Applications'),
(15, 'Rahul', 'Singh', 19, 'Male', 'Computer Science'),
(16, 'Ravi', 'Raj', 20, 'Male', 'Data Science'),
(17, 'Vikram', 'Nair', 19, 'Female', 'Cybersecurity'),
(18, 'Latha', 'Verma', 21, 'Female', 'Information Technology');
--UPDATE – Modify existing data
UPDATE BCAStudents
SET Age = 21, Department = 'AI & ML'
WHERE StudentID = 1;
--DELETE – Remove data from the table
DELETE FROM BCAStudents WHERE StudentID = 2;
