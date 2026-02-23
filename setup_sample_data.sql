-- Sample Data for PostgreSQL Practice
-- Creating tables with meaningful data for learning SQL

-- Students Table
DROP TABLE IF EXISTS students CASCADE;
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INTEGER,
    city VARCHAR(50),
    enrollment_date DATE DEFAULT CURRENT_DATE
);

-- Courses Table
DROP TABLE IF EXISTS courses CASCADE;
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INTEGER,
    department VARCHAR(50)
);

-- Enrollments Table
DROP TABLE IF EXISTS enrollments CASCADE;
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    course_id INTEGER REFERENCES courses(course_id),
    grade VARCHAR(2),
    semester VARCHAR(20)
);

-- Employees Table
DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE,
    department VARCHAR(50)
);

-- Insert Students Data
INSERT INTO students (first_name, last_name, email, age, city, enrollment_date) VALUES
('Rakib', 'Ahmed', 'rakib@example.com', 22, 'Dhaka', '2023-01-15'),
('Sadia', 'Rahman', 'sadia@example.com', 21, 'Chittagong', '2023-01-20'),
('Tanvir', 'Hassan', 'tanvir@example.com', 23, 'Dhaka', '2022-09-10'),
('Nusrat', 'Jahan', 'nusrat@example.com', 20, 'Sylhet', '2023-02-01'),
('Fahim', 'Khan', 'fahim@example.com', 24, 'Khulna', '2022-08-15'),
('Mim', 'Akter', 'mim@example.com', 21, 'Dhaka', '2023-01-18'),
('Shakib', 'Islam', 'shakib@example.com', 22, 'Rajshahi', '2022-09-25'),
('Ritu', 'Sarkar', 'ritu@example.com', 20, 'Dhaka', '2023-02-10'),
('Arif', 'Hossain', 'arif@example.com', 23, 'Chittagong', '2022-10-05'),
('Tisha', 'Roy', 'tisha@example.com', 21, 'Dhaka', '2023-01-25');

-- Insert Courses Data
INSERT INTO courses (course_name, credits, department) VALUES
('Database Systems', 3, 'Computer Science'),
('Data Structures', 3, 'Computer Science'),
('Web Development', 3, 'Computer Science'),
('Machine Learning', 4, 'Computer Science'),
('Operating Systems', 3, 'Computer Science'),
('Digital Marketing', 3, 'Business'),
('Financial Accounting', 3, 'Business'),
('Physics I', 4, 'Science'),
('Chemistry I', 4, 'Science'),
('Calculus', 4, 'Mathematics');

-- Insert Enrollments Data
INSERT INTO enrollments (student_id, course_id, grade, semester) VALUES
(1, 1, 'A', 'Spring 2023'),
(1, 2, 'B+', 'Spring 2023'),
(2, 1, 'A-', 'Spring 2023'),
(2, 3, 'A', 'Spring 2023'),
(3, 2, 'B', 'Fall 2022'),
(3, 4, 'A', 'Fall 2022'),
(4, 1, 'A+', 'Spring 2023'),
(4, 5, 'A', 'Spring 2023'),
(5, 3, 'B+', 'Fall 2022'),
(5, 6, 'A-', 'Fall 2022'),
(6, 1, 'A', 'Spring 2023'),
(6, 2, 'A-', 'Spring 2023'),
(7, 4, 'B+', 'Fall 2022'),
(7, 5, 'A', 'Fall 2022'),
(8, 1, 'A+', 'Spring 2023'),
(9, 2, 'B', 'Fall 2022'),
(10, 3, 'A', 'Spring 2023');

-- Insert Employees Data
INSERT INTO employees (name, position, salary, hire_date, department) VALUES
('Karim Ahmed', 'Software Engineer', 75000.00, '2020-03-15', 'IT'),
('Fatima Khan', 'Senior Developer', 95000.00, '2018-07-01', 'IT'),
('Rahman Ali', 'Manager', 120000.00, '2015-01-20', 'Management'),
('Nadia Islam', 'HR Specialist', 65000.00, '2021-05-10', 'HR'),
('Hasan Mahmud', 'Database Admin', 85000.00, '2019-09-01', 'IT'),
('Ayesha Begum', 'Accountant', 70000.00, '2020-11-15', 'Finance'),
('Rahim Mia', 'Junior Developer', 55000.00, '2022-02-01', 'IT'),
('Sabrina Akter', 'Product Manager', 110000.00, '2017-06-15', 'Management'),
('Jamal Uddin', 'DevOps Engineer', 90000.00, '2019-04-20', 'IT'),
('Rupa Das', 'Marketing Manager', 80000.00, '2020-08-10', 'Marketing');

-- Display table counts
SELECT 'students' as table_name, COUNT(*) as record_count FROM students
UNION ALL
SELECT 'courses', COUNT(*) FROM courses
UNION ALL
SELECT 'enrollments', COUNT(*) FROM enrollments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees;
