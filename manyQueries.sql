-- সব students দেখো
SELECT * FROM students;

-- শুধু Dhaka এর students
SELECT * FROM students WHERE city = 'Dhaka';

-- Students age অনুযায়ী sort করে
SELECT * FROM students ORDER BY age DESC;

-- Computer Science courses
SELECT * FROM courses WHERE department = 'Computer Science';

-- কোন student কোন course নিয়েছে (JOIN)
SELECT s.first_name, s.last_name, c.course_name, e.grade 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Average salary by department
SELECT department, AVG(salary) as avg_salary 
FROM employees 
GROUP BY department;

-- IT department এর employees
SELECT * FROM employees WHERE department = 'IT';

-- 80000 এর বেশি salary পায় কারা
SELECT name, position, salary 
FROM employees 
WHERE salary > 80000 
ORDER BY salary DESC;