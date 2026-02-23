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
