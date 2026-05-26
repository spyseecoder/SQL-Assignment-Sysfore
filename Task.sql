
CREATE DATABASE college;
USE college;

-- TASK 1


CREATE TABLE mst_department (
    department_id INT IDENTITY(1,1) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    PRIMARY KEY (department_id)
);

CREATE TABLE tbl_student (
    student_id INT IDENTITY(1,1) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    enrollment_year INT,
    department_id INT,
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    PRIMARY KEY (student_id),
    FOREIGN KEY (department_id) REFERENCES mst_department(department_id)
);

-- Insert Departments
INSERT INTO mst_department (department_name, location)
VALUES 
('Computer Science', 'Building A'),
('Mathematics', 'Building B'),
('Physics', 'Building C'),
('Biology', 'Building D'),
('Engineering', 'Building E');

-- Insert Students
INSERT INTO tbl_student (first_name, last_name, enrollment_year, department_id)
VALUES 
('Alice', 'Smith', 2021, 1),
('Bob', 'Johnson', 2022, 1),
('Charlie', 'Brown', 2020, 2),
('Diana', 'Miller', 2023, 3),
('Ethan', 'Davis', 2021, 4),
('Fiona', 'Wilson', 2022, 5);

-- Update
UPDATE tbl_student
SET enrollment_year = 2024,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE first_name LIKE 'A%' AND last_name LIKE '%h' AND is_active = 1;

-- Soft Delete Student
UPDATE tbl_student
SET is_active = 0,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE first_name = 'Charlie' AND last_name = 'Brown';

-- Soft Delete Department
UPDATE mst_department
SET is_active = 0,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE department_name = 'Engineering';

-- Queries
SELECT * FROM mst_department;
SELECT * FROM tbl_student;

UPDATE tbl_student 
SET enrollment_year = 2024, 
    updated_on = CURRENT_TIMESTAMP, 
    updated_by = 'admin_user'
WHERE first_name = 'Bob' AND is_active = 1;

SELECT COUNT(*) AS ActiveStudents 
FROM tbl_student 
WHERE is_active = 1 AND last_name LIKE 'S%';

INSERT INTO tbl_student (first_name, last_name, enrollment_year, department_id) 
VALUES ('George', 'Smith', 2023, 1);


-- TASK 2


CREATE TABLE mst_course (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    credits INT,
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    FOREIGN KEY (department_id) REFERENCES mst_department(department_id)
);

CREATE TABLE tbl_enrollment (
    enrollment_id INT IDENTITY(1,1) PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    grade VARCHAR(5),
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    FOREIGN KEY (student_id) REFERENCES tbl_student(student_id),
    FOREIGN KEY (course_id) REFERENCES mst_course(course_id)
);

CREATE TABLE mst_faculty (
    faculty_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INT,
    email VARCHAR(100),
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    FOREIGN KEY (department_id) REFERENCES mst_department(department_id)
);

-- Insert Courses
INSERT INTO mst_course (course_name, department_id, credits)
VALUES
('Data Structures', 1, 4),
('Database Management Systems', 1, 4),
('Linear Algebra', 2, 3),
('Quantum Physics', 3, 4),
('Genetics', 4, 3),
('Thermodynamics', 5, 4);

-- Insert Faculty
INSERT INTO mst_faculty (first_name, last_name, department_id, email)
VALUES
('Ravi', 'Kumar', 1, 'ravi.kumar@college.com'),
('Sneha', 'Iyer', 2, 'sneha.iyer@college.com'),
('Arjun', 'Mehta', 3, 'arjun.mehta@college.com'),
('Priya', 'Sharma', 4, 'priya.sharma@college.com'),
('Vikas', 'Rao', 5, 'vikas.rao@college.com');

-- Insert Enrollment
INSERT INTO tbl_enrollment (student_id, course_id, grade)
VALUES
(1, 1, 'A'),
(1, 2, 'B'),
(2, 1, 'A'),
(2, 2, 'A'),
(3, 3, 'B'),
(4, 4, 'A'),
(5, 5, 'C'),
(6, 6, 'B');

SELECT * FROM tbl_enrollment WHERE is_active = 1;

-- JOINS

SELECT s.first_name, s.last_name, d.department_name
FROM tbl_student s
INNER JOIN mst_department d 
ON s.department_id = d.department_id
WHERE s.is_active = 1;

SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM tbl_student s
JOIN tbl_enrollment e 
ON s.student_id = e.student_id
JOIN mst_course c 
ON e.course_id = c.course_id
WHERE s.is_active = 1;

SELECT 
    s.first_name,
    s.last_name,
    d.department_name,
    c.course_name,
    e.grade
FROM tbl_student s
JOIN mst_department d 
ON s.department_id = d.department_id
JOIN tbl_enrollment e 
ON s.student_id = e.student_id
JOIN mst_course c 
ON e.course_id = c.course_id
WHERE s.is_active = 1;

SELECT 
    s.first_name,
    s.last_name,
    c.course_name
FROM tbl_student s
LEFT JOIN tbl_enrollment e 
ON s.student_id = e.student_id
LEFT JOIN mst_course c 
ON e.course_id = c.course_id;

SELECT 
    s.first_name,
    COUNT(e.course_id) AS total_courses
FROM tbl_student s
LEFT JOIN tbl_enrollment e 
ON s.student_id = e.student_id
GROUP BY s.first_name;



-- TASK 3 (Stored Procedure)


CREATE PROCEDURE usp_GetActiveStudents
    @DepartmentId INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT first_name, last_name 
    FROM tbl_student
    WHERE is_active = 1
    AND (@DepartmentId IS NULL OR department_id = @DepartmentId);
END;

EXEC usp_GetActiveStudents 1;

--- right join 

SELECT 
    s.first_name,
    e.course_id
FROM tbl_student s
RIGHT JOIN tbl_enrollment e 
    ON s.student_id = e.student_id;


-- left join 
SELECT 
    s.first_name,
    s.last_name,
    c.course_name
FROM tbl_student s
LEFT JOIN tbl_enrollment e 
    ON s.student_id = e.student_id
LEFT JOIN mst_course c 
    ON e.course_id = c.course_id;


-- full join 
SELECT 
    s.first_name,
    e.course_id
FROM tbl_student s
FULL JOIN tbl_enrollment e 
    ON s.student_id = e.student_id;


-- sef join 
SELECT s1.first_name ,s2.last_name
FROM tbl_student s1
JOIN tbl_student s2
ON s1.department_id = s2.department_id;


--cross join
SELECT 
    s.first_name,
    c.course_name
FROM tbl_student s
CROSS JOIN mst_course c;



--stored procedure for fetching details 
CREATE PROCEDURE usp_GetActiveStudentsByDeptId
    @DepartmentId INT = NULL
AS
BEGIN
SET NOCOUNT ON;
SELECT first_name, last_name
FROM tbl_student
WHERE is_active = 1 AND
(@DepartmentId IS NULL OR department_id = @DepartmentId);
END;


exec usp_GetActiveStudentsByDeptId 1;


---store procedure joins
--CREATE PROCEDURE usp_GetStudentCourseDetails
ALTER PROCEDURE usp_GetStudentCourseDetails
--@CourseId INT = NULL
AS
BEGIN
SET NOCOUNT ON;
SELECT 
s.first_name,
s.last_name,
c.course_name,
e.grade
FROM tbl_student s
JOIN tbl_enrollment e 
ON s.student_id = e.student_id
JOIN mst_course c 
ON e.course_id = c.course_id
WHERE s.is_active = 1
--AND (@CourseId IS NULL OR c.course_id = @CourseId)
;
END;

exec usp_GetStudentCourseDetails 
--2
;

 --stop database college and drop database college1;
 ALTER DATABASE college1 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE college1;
use college;

select * from tbl_student;

-- udt creation 

CREATE TYPE StudentType AS TABLE
(
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    enrollment_year INT,
    department_id INT
);


CREATE PROCEDURE usp_InsertListOfStudents
@Students StudentType READONLY
AS
BEGIN
SET NOCOUNT ON;
INSERT INTO tbl_student 
(first_name, last_name, enrollment_year, department_id)
SELECT first_name, last_name, enrollment_year, department_id
FROM @Students;
END;

--delare to create variable of type StudentType and insert data into it
DECLARE @StudentData StudentType;
--run it together so that the variable is created and data is inserted into it
INSERT INTO @StudentData VALUES
('Rahul', 'Verma', 2023, 1),
('Anita', 'Sharma', 2022, 2),
('Kiran', 'Das', 2024, 3);
EXEC usp_InsertListOfStudents @StudentData;

select * from tbl_student;

