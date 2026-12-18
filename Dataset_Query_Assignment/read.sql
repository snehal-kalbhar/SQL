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

-- 15 FIND THE AVERAGE AGE OF STUDENTS IN EACH DEPARTMENT
SELECT department_name , AVG(age) AS Average_Age_Of_Student FROM students S 
JOIN departments D 
ON S.department_id=D.department_id
GROUP BY department_name;

-- 16 DISPLAY DEPARTMENTS HAVING MORE THAN 2 STUDENTS
SELECT department_name FROM students S 
JOIN departments D 
ON S.department_id=D.department_id
GROUP BY department_name
HAVING COUNT(*)>2;

-- 17 FIND THE HIGHEST COURSE FEE
SELECT MAX(fees) AS HIGHEST_COURSE_FEE FROM courses;

-- 18 FIND THE TOTAL NUMBER OF ENROLLMENTS IN EACH COURSE
SELECT course_name, COUNT(*) AS TOTAL_ENROLLMENTS FROM courses C 
JOIN enrollments E 
ON E.course_id=C.course_id
GROUP BY course_name;

-- 19 DISPLAY STUDENT NAMES WITH THEIR DEPARTMENT NAMES
SELECT student_name, department_name FROM students S 
JOIN departments D 
ON S.department_id=D.department_id;

-- 20 DISPLAY STUDENT NAMES WITH THEIR PHONE NUMBERS
SELECT student_name, phone FROM students S 
JOIN student_profiles SP
ON S.student_id=SP.student_id;

-- 21 DISPLAY STUDENT NAMES WITH THEIR CITY
SELECT student_name, city FROM students S 
JOIN student_profiles SP
ON S.student_id=SP.student_id;

-- 22 DISPLAY STUDENT NAMES WITH THEIR ENROLLED COURSE NAMES
SELECT student_name, course_name FROM students S 
JOIN enrollments E
ON S.student_id=E.student_id
JOIN courses C
ON E.course_id=C.course_id;

-- 23 DISPLAY STUDENT NAMES, COURSE NAMES AND MARKS
SELECT student_name, course_name, marks FROM students S 
JOIN enrollments E
ON S.student_id=E.student_id
JOIN courses C
ON E.course_id=C.course_id;

-- 24 DISPLAY ALL COURSES WITH THE NUMBER OF STUDENTS ENROLLED
SELECT course_name, COUNT(*) AS TOTAL_ENROLLMENTS FROM students S 
JOIN enrollments E
ON S.student_id=E.student_id
JOIN courses C
ON E.course_id=C.course_id
GROUP BY course_name;

-- 25 FIND STUDENTS ENROLLED IN MORE THAN 1 COURSE
SELECT student_name FROM students S 
JOIN enrollments E
ON S.student_id=E.student_id
JOIN courses C
ON E.course_id=C.course_id
GROUP BY student_name
HAVING COUNT(*)>1;

-- 26 DISPLAY DEPARTMENT NAMES WITH THEIR STUDENT COUNT 
SELECT department_name, COUNT(*) AS Student_Count FROM students S 
JOIN departments D 
ON S.department_id=D.department_id
GROUP BY department_name;

-- 27 DISPLAY STUDENT NAMES,DEPARTMENT NAME AND COURSE NAMES 
SELECT student_name, department_name, course_name FROM departments D
JOIN students S
ON D.department_id=S.department_id
JOIN enrollments E
ON S.student_id=E.student_id
JOIN courses C
ON E.course_id=C.course_id;

-- 28 FIND STUDENTS WHO HAVE NOT ENROLLED IN ANY COURSE
SELECT * FROM students S
JOIN enrollments E 
ON S.student_id=E.student_id
WHERE course_id IS NULL;

-- 29 FIND STUDENTS WHOSE AGE IS GREATER THAN THE AVERAGE AGE 
SELECT * FROM students
WHERE AGE>(
                SELECT AVG(age) FROM students
            );

-- 30 FIND STUDENTS WHO SCORED MORE THAN 85 MARKS
SELECT student_name, marks FROM students S
JOIN enrollments E 
ON S.student_id=E.student_id
WHERE marks>85;

-- 31 FIND STUDENT WHO SCORED HIGHEST MARKS
SELECT student_name, marks FROM students S
JOIN enrollments E 
ON S.student_id=E.student_id
WHERE marks=(
    SELECT MAX(marks) FROM enrollments 
);

-- 32 FIND COURSES WHOSE FEES IS GREATER THAN THE AVERAGE COURSE FEE 
SELECT * FROM courses
WHERE fees>(
                SELECT AVG(fees) FROM courses
            );

-- 33 FIND STUDENTS WHO ENROLLED IN JAVA
SELECT * FROM students S
JOIN enrollments E 
ON S.student_id=E.student_id
JOIN courses C 
ON C.course_id=E.course_id
WHERE course_name IN ('Java');

-- 34 FIND STUDENTS WHO ENROLLED IN BOTH JAVA AND PYTHON
SELECT student_name, COUNT(*) FROM students S
JOIN enrollments E 
ON S.student_id=E.student_id
JOIN courses C 
ON C.course_id=E.course_id
GROUP BY student_name
HAVING course_name IN ('Java','Python');

-- 35 FIND THE DEPARTMENT HAVING THE MAXIMUM NUMBER OF STUDENTS 
CREATE VIEW DEPARTMENTWISE_STUDENT_COUNT AS
( SELECT department_name, COUNT(*) AS TOTAL_COUNT FROM students S 
  JOIN departments D 
  ON S.department_id=D.department_id
  GROUP BY department_name
);
SELECT department_name, MAX(TOTAL_COUNT) FROM DEPARTMENTWISE_STUDENT_COUNT ;


-- 36 FIND THE SECOND HIGHEST MARKS USING A SUBQUERY
SELECT MAX(marks) AS SEC_HIGHEST_MARKS FROM enrollments
WHERE marks<(
    SELECT MAX(marks) FROM enrollments
);

-- 37 FIND THE COURSE HAVING THE MAXIMUM NUMBER OF ENROLLMENTS
CREATE VIEW COURSES_ENROLLMENT_COUNT AS 
(
SELECT course_name, COUNT(*) TOTAL_ENROLLMENTS FROM courses C 
JOIN enrollments E 
ON C.course_id=E.course_id
GROUP BY course_name
);
SELECT course_name, MAX(TOTAL_ENROLLMENTS) FROM COURSES_ENROLLMENT_COUNT;

-- 38 find the course having the highest average marks
CREATE VIEW COURSES_AVG_MARKS AS 
(
SELECT course_name, AVG(marks) AS AVG_MARKS FROM courses C 
JOIN enrollments E 
ON C.course_id=E.course_id
GROUP BY course_name
);
SELECT course_name, MAX(AVG_MARKS) FROM COURSES_AVG_MARKS;

-- 39 find students who enrolled in Java but not Python
SELECT student_name FROM students S 
JOIN enrollments E 
ON S.student_id=E.student_id
JOIN courses C 
ON E.course_id=C.course_id
GROUP BY student_name
HAVING course_name IN ('Java') AND NOT IN ('Python');

-- 40 FIND STUDENTS WHO ENROLLED IN EVERY AVAILABLE COURSES
SELECT student_name FROM students S 
JOIN enrollments E 
ON S.student_id=E.student_id
JOIN courses C 
ON E.course_id=C.course_id
GROUP BY student_name
HAVING course_name IN (
    SELECT course_name FROM courses
);


