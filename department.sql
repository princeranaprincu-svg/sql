/* =========================================================
   PART A — CREATE TABLES (3NF)
   ========================================================= */

/* Departments Table — stores department details */
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,          -- Unique department ID
    dept_name VARCHAR(50) UNIQUE      -- Unique department name
);

/* Courses Table — stores courses and links to departments */
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,        -- Unique course ID
    course_name VARCHAR(100),         -- Course title
    dept_id INT,                      -- Department ID (FK)
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

/* Students Table — stores student details */
CREATE TABLE Students (
    student_id INT PRIMARY KEY,       -- Unique student ID
    name VARCHAR(50) NOT NULL,        -- Student name
    dob DATE                          -- Date of birth
);

/* Enrollments Table — stores course enrollments for students */
CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY,        -- Unique enrollment ID
    student_id INT,                   -- Student ID (FK)
    course_id INT,                     -- Course ID (FK)
    grade VARCHAR(2),                  -- Grade received
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

/* =========================================================
   PART B — INSERT SAMPLE DATA
   ========================================================= */

/* Insert departments */
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Computer Science'),
(2, 'Electronics');

/* Insert courses */
INSERT INTO Courses (course_id, course_name, dept_id) VALUES
(101, 'DBMS', 1),
(102, 'Operating Systems', 1),
(103, 'Computer Networks', 1);

/* Insert students */
INSERT INTO Students (student_id, name, dob) VALUES
(1, 'Ashish', '2002-03-14'),
(2, 'Smaran', '2001-08-22'),
(3, 'Vaibhav', '2003-01-05');

/* Insert initial enrollments */
INSERT INTO Enrollments (enroll_id, student_id, course_id, grade) VALUES
(1, 1, 101, 'A'),
(2, 1, 102, 'B+'),
(3, 1, 103, 'A');

/* =========================================================
   PART C — TRANSACTION WITH SAVEPOINT
   ========================================================= */

-- Start transaction
START TRANSACTION;

-- First enrollment for Smaran
INSERT INTO Enrollments (enroll_id, student_id, course_id, grade)
VALUES (4, 2, 101, 'B');

-- Set SAVEPOINT before second enrollment
SAVEPOINT before_second_enrollment;

-- Second enrollment for Smaran (if this fails, rollback to savepoint)
INSERT INTO Enrollments (enroll_id, student_id, course_id, grade)
VALUES (5, 2, 102, 'A');

-- Commit transaction if all successful
COMMIT;

-- Display final Enrollments table
SELECT * FROM Enrollments;

/* =========================================================
   PART D — PERMISSIONS
   ========================================================= */

-- Create a user (replace 'password123' with a secure password)
CREATE USER 'edu_user'@'localhost' IDENTIFIED BY 'password123';

-- Grant SELECT permission on Enrollments to the user
GRANT SELECT ON Enrollments TO 'edu_user'@'localhost';

-- Apply changes
FLUSH PRIVILEGES;

