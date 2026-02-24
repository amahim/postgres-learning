SELECT * FROM students;

/* Alter use kre notun column add krlm*/
ALTER TABLE students
    ADD COLUMN fathers_name VARCHAR(50) DEFAULT 'Mahim Arif' NOT NULL;

DELETE FROM students WHERE student_id = 12;

-- Get data for student id 11
SELECT * FROM students WHERE student_id = 1;

UPDATE students SET email = 'Rakib@hotmail.com' WHERE student_id = 1;

ALTER TABLE students
   RENAME COLUMN city TO address;

ALTER TABLE students
    ALTER COLUMN address TYPE VARCHAR(200);

SELECT * FROM courses;

ALTER TABLE courses
    ADD CONSTRAINT unique_course_name UNIQUE (course_name);

 
ALTER TABLE students
    ADD CONSTRAINT unique_last_name PRIMARY KEY (last_name);



ALTER TABLE courses
    ADD CONSTRAINT unique_course_id PRIMARY KEY (course_id);

    SELECT conname AS constraint_name, contype AS constraint_type
FROM pg_constraint 
WHERE conrelid = 'courses'::regclass;


SELECT 
    kcu.column_name
FROM 
    information_schema.table_constraints tc
JOIN 
    information_schema.key_column_usage kcu 
    ON tc.constraint_name = kcu.constraint_name 
    AND tc.table_schema = kcu.table_schema
WHERE 
    tc.constraint_type = 'PRIMARY KEY' 
    AND tc.table_name = 'students';