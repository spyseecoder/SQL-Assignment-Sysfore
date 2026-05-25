--Task 1  create 2 tables , create relationship between those table and perform crud opertions

use college;
CREATE TABLE mst_department (
    department_id int identity(1,1) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100) DEFAULT 'system',
    updated_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100) DEFAULT 'system',
    is_active INT DEFAULT 1,
    PRIMARY KEY (department_id)
);

--child table for Students
CREATE TABLE tbl_student (
    student_id INT identity(1,1) NOT NULL,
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


--5 records into the master department table
INSERT INTO mst_department (department_name, location)
VALUES 
    ('Computer Science', 'Building A'),
    ('Mathematics', 'Building B'),
    ('Physics', 'Building C'),
    ('Biology', 'Building D'),
    ('Engineering', 'Building E');

-- 6 records into the student table
INSERT INTO tbl_student (first_name, last_name, enrollment_year, department_id)
VALUES 
    ('Alice', 'Smith', 2021, 1),
    ('Bob', 'Johnson', 2022, 1),
    ('Charlie', 'Brown', 2020, 2),
    ('Diana', 'Miller', 2023, 3),
    ('Ethan', 'Davis', 2021, 4),
    ('Fiona', 'Wilson', 2022, 5);




-- 4. UPDATE OPERATION
UPDATE tbl_student
SET enrollment_year = 2024,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE first_name like 'A%' AND last_name = '%h' AND is_active = 1;


-- 5. DELETE OPERATION (Soft Deletes)
-- Soft delete a student by marking the is_active flag as false (0)
UPDATE tbl_student
SET is_active = 0,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE first_name = 'Charlie' AND last_name = 'Brown';

-- Soft delete a department by marking the is_active flag as false (0)
UPDATE mst_department
SET is_active = 0,
    updated_on = CURRENT_TIMESTAMP,
    updated_by = 'admin_user'
WHERE department_name = 'Engineering';





select * from mst_department;

select * from tbl_student;



update tbl_student set enrollment_year = 2024, updated_on = CURRENT_TIMESTAMP, updated_by = 'admin_user' 
where first_name = 'Bob' and is_active = 1;

select COUNT(*) as ActiveStudents from tbl_student where is_active = 1 and last_name='S';

insert into tbl_student (first_name, last_name, enrollment_year, department_id) values ('George', 'Smith', 2023, 1);


--Task 2   craete 3 more tables in same DB and manage relationship , insert data and perform join operations 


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
    FOREIGN KEY (department_id) REFERENCES mst_department1(department_id)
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
    FOREIGN KEY (student_id) REFERENCES tbl_student1(student_id),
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
    FOREIGN KEY (department_id) REFERENCES mst_department1(department_id)
);



INSERT INTO mst_course (course_name, department_id, credits)
VALUES
    ('Data Structures', 1, 4),
    ('Database Management Systems', 1, 4),
    ('Linear Algebra', 2, 3),
    ('Quantum Physics', 3, 4),
    ('Genetics', 4, 3),
    ('Thermodynamics', 5, 4);

INSERT INTO mst_faculty (first_name, last_name, department_id, email)
VALUES
    ('Ravi', 'Kumar', 1, 'ravi.kumar@college.com'),
    ('Sneha', 'Iyer', 2, 'sneha.iyer@college.com'),
    ('Arjun', 'Mehta', 3, 'arjun.mehta@college.com'),
    ('Priya', 'Sharma', 4, 'priya.sharma@college.com'),
    ('Vikas', 'Rao', 5, 'vikas.rao@college.com');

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

select * from tbl_enrollment where is_active = 1;


SELECT s.first_name,s.last_name,d.department_name
FROM tbl_student1 s
INNER JOIN mst_department1 d 
    ON s.department_id = d.department_id
WHERE s.is_active = 1;




SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM tbl_student1 s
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
FROM tbl_student1 s
JOIN mst_department1 d 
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
FROM tbl_student1 s
LEFT JOIN tbl_enrollment e 
    ON s.student_id = e.student_id
LEFT JOIN mst_course c 
    ON e.course_id = c.course_id;


SELECT 
    s.first_name,
    COUNT(e.course_id) AS total_courses
FROM tbl_student1 s
LEFT JOIN tbl_enrollment e 
    ON s.student_id = e.student_id
GROUP BY s.first_name;



