CREATE DATABASE UniversityDB;
USE UniversityDB;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Major VARCHAR(50),
    Email VARCHAR(100)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade CHAR(2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- 3. Inserting Data
INSERT INTO Students (StudentID, Name, Age, Major, Email) VALUES
(1, 'Krisha', 20, 'Computer Science', 'krisha@uni.edu'),
(2, 'Arjun', 22, 'Computer Science', 'arjun@uni.edu'),
(3, 'Harry', 19, 'Data Science', 'harry@uni.edu'),
(4, 'Shruti', 21, 'Mathematics', 'shruti@uni.edu'),
(5, 'Krupali', 23, 'Data Science', 'krupali@uni.edu'),
(6, 'Harmy', 24, 'AI', 'harmyuni.edu'),
(7, 'Deep', 18, 'Computer Science', 'deep@uni.edu'),
(8, 'Prachi', 22, 'AI', 'prachi@uni.edu');
SELECT * FROM Students;

INSERT INTO Courses (CourseID, CourseName, Credits) VALUES
(101, 'Database Systems', 4),
(102, 'Machine Learning', 3),
(103, 'Algorithms', 4),
(104, 'Linear Algebra', 3),
(105, 'Computer Networks', 3);

SELECT * FROM Courses;

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, Grade) VALUES
(201, 1, 101, 'A'),
(202, 1, 102, 'B'),
(203, 2, 101, 'B'),
(204, 2, 103, 'A'),
(205, 3, 102, 'A'),
(206, 3, 104, 'C'),
(207, 4, 104, 'B'),
(208, 5, 102, 'A'),
(209, 5, 105, 'B'),
(210, 6, 103, 'B'),
(211, 6, 105, 'A'),
(212, 7, 101, 'C'),
(213, 8, 102, 'A'),
(214, 8, 103, 'B');

SELECT * FROM Enrollments;

INSERT INTO Departments (DeptID, DeptName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'AI'),
(4, 'Data Science');

SELECT * FROM Departments;

-- 4. Alter and Drop
ALTER TABLE Students ADD CONSTRAINT AgeCheck CHECK (Age >= 17);
ALTER TABLE Students DROP CONSTRAINT AgeCheck;

DROP TABLE Departments;

-- 5. Query
SELECT Name, Major FROM Students WHERE Age > 19;
SELECT AVG(Age) AS AvgAge FROM Students;

SELECT * FROM Students WHERE Age > 20 AND Major = 'Computer Science';

-- 6. Ranking & Window Functions
SELECT Name, Grade,
       RANK() OVER (ORDER BY Grade DESC) AS RankInClass
FROM Enrollments;
-- 7. Joins
-- Inner join
SELECT s.Name, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

-- Left join
SELECT s.Name, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- Cross join
SELECT s.Name, c.CourseName
FROM Students s CROSS JOIN Courses c;

-- Self join
SELECT s1.Name AS Student1, s2.Name AS Student2
FROM Students s1
JOIN Students s2 
  ON s1.Major = s2.Major 
 AND s1.StudentID <> s2.StudentID;
 
-- 8. Subqueries
-- Students older than average
-- Students with grade 'A'
SELECT Name FROM Students s
WHERE EXISTS (
   SELECT * FROM Enrollments e
   WHERE e.StudentID = s.StudentID AND e.Grade = 'A'
);

-- Average age per major
SELECT Major, AvgAge
FROM (SELECT Major, AVG(Age) AS AvgAge FROM Students GROUP BY Major) t;

-- 9. Set Operations
SELECT Name FROM Students
UNION
SELECT CourseName FROM Courses;

-- 10. Indexing
CREATE INDEX idx_student_major ON Students(Major);
DROP INDEX idx_student_major ON Students;

-- 11. Ordering & Limits
SELECT Name, Age FROM Students ORDER BY Age DESC;
SELECT Name, Age FROM Students ORDER BY Age DESC, Name ASC;
SELECT * FROM Students LIMIT 5;

-- 12. Transactions
START TRANSACTION;
INSERT INTO Enrollments VALUES (300, 1, 105, 'A');
UPDATE Students SET Major = 'AI' WHERE StudentID = 1;
COMMIT;

SELECT * FROM Students;
SELECT * FROM Enrollments;


