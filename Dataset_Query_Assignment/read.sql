SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM student_profiles;
SELECT * FROM courses;
SELECT * FROM enrollments;
SHOW TABLES;

-- 1 display all students//
SELECT student_name FROM students;

-- 2 display students older than 21//
SELECT student_name,age FROM students
where age>21;

-- 3 find all female students
SELECT * FROM students
WHERE gender='Female';

-- 4 Display students belonging to the CS department
SELECT student_name FROM students S 
JOIN departments D 
ON S.department_id=D.department_id
WHERE department_name='Computer Science';

-- 5 find students whose name starts with a
SELECT * FROM students
WHERE LEFT(student_name,1)='A' OR LEFT(student_name,1)='a';

-- 6 Display students in descending order of age
SELECT * FROM students
ORDER BY age DESC;

-- 7 FIND STUDENTS AGED BETWEEN 20 AND 23
SELECT * FROM students
WHERE age>=20 AND age<=23;

-- 8 FIND STUDENTS FROM PUNE
SELECT student_name, city FROM students S 
JOIN student_profiles SP 
ON S.student_id=SP.student_id
WHERE city='Pune';

-- 9 COUNT THE TOTAL NUMBER OF STUDENTS
SELECT COUNT(*) AS Student_Count FROM students;

-- 10 FIND THE AVERAGE AGE OF STUDENTS
SELECT AVG(age) as Average_Age_Of_Student FROM students;

-- 11 FIND THE MAXIMUM AGE OF STUDENTS
SELECT MAX(age) AS MAX_AGE FROM students;

-- 12 FIND THE MINIMUM AGE OF STUDENTS
SELECT MIN(age) AS MIN_AGE FROM students;

-- 13 COUNT MALE AND FEMALE STUDENTS
SELECT gender, COUNT(*) AS TOTAL_COUNT FROM students
GROUP BY gender;

-- 14 FIND THE TOTAL NUMBER OF STUDENTS IN EACH DEPARTMENT 
SELECT department_name, COUNT(*) AS Student_Count FROM students S 
JOIN departments D 
ON S.department_id=D.department_id
GROUP BY department_name;