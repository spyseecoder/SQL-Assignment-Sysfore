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

