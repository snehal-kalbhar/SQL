-- College Management System SQL Dataset
-- MySQL 8+
-- Relationships:
-- departments 1 ---- many students
-- students 1 ---- 1 student_profiles (student_id is UNIQUE)
-- students many ---- many courses through enrollments

CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

-- Drop tables in dependency order so the script can be rerun.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_profiles;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'Computer Science', 'Pune'),
(2, 'Information Technology', 'Mumbai'),
(3, 'Mechanical', 'Kolhapur'),
(4, 'Electronics', 'Nashik'),
(5, 'Civil', 'Pune');

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT,
    gender VARCHAR(10),
    department_id INT,
    admission_date DATE,
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO students
(student_id, student_name, email, age, gender, department_id, admission_date) VALUES
(101, 'Rahul', 'rahul@gmail.com', 21, 'Male', 1, '2024-06-10'),
(102, 'Priya', 'priya@gmail.com', 22, 'Female', 1, '2024-06-12'),
(103, 'Amit', 'amit@gmail.com', 20, 'Male', 2, '2024-06-15'),
(104, 'Sneha', 'sneha@gmail.com', 21, 'Female', 2, '2024-06-18'),
(105, 'Rohit', 'rohit@gmail.com', 23, 'Male', 3, '2024-06-20'),
(106, 'Pooja', 'pooja@gmail.com', 20, 'Female', 1, '2024-06-22'),
(107, 'Akash', 'akash@gmail.com', 22, 'Male', 4, '2024-06-25'),
(108, 'Neha', 'neha@gmail.com', 21, 'Female', 5, '2024-06-28'),
(109, 'Vikas', 'vikas@gmail.com', 24, 'Male', 2, '2024-07-01'),
(110, 'Anjali', 'anjali@gmail.com', 22, 'Female', 1, '2024-07-05'),
(111, 'Anjuu', 'anjuu@gmail.com', 22, 'Female', 1, '2024-07-05');

CREATE TABLE student_profiles (
    profile_id INT PRIMARY KEY,
    student_id INT UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(100),
    address VARCHAR(200),
    CONSTRAINT fk_profiles_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO student_profiles
(profile_id, student_id, phone, city, address) VALUES
(1, 101, '9876543210', 'Pune', 'Kothrud'),
(2, 102, '9876543211', 'Mumbai', 'Andheri'),
(3, 103, '9876543212', 'Pune', 'Hadapsar'),
(4, 104, '9876543213', 'Nashik', 'College Road'),
(5, 105, '9876543214', 'Kolhapur', 'Rajarampuri'),
(6, 106, '9876543215', 'Pune', 'Wakad'),
(7, 107, '9876543216', 'Nashik', 'Gangapur Road'),
(8, 108, '9876543217', 'Pune', 'Baner'),
(9, 109, '9876543218', 'Mumbai', 'Thane'),
(10, 110, '9876543219', 'Pune', 'Viman Nagar'),
(11, 111, '9876543220', 'Pune', 'Viman Nagar');

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    fees DECIMAL(10,2),
    duration INT
);

INSERT INTO courses (course_id, course_name, fees, duration) VALUES
(201, 'Java', 15000, 6),
(202, 'Python', 12000, 5),
(203, 'React JS', 10000, 3),
(204, 'SQL', 5000, 2),
(205, 'Flutter', 12000, 4),
(206, 'AWS', 8000, 2);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    marks INT,
    status VARCHAR(20),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollments
(enrollment_id, student_id, course_id, enrollment_date, marks, status) VALUES
(1, 101, 201, '2024-07-10', 85, 'Completed'),
(2, 101, 204, '2024-07-12', 90, 'Completed'),
(3, 102, 202, '2024-07-15', 78, 'Completed'),
(4, 102, 203, '2024-07-18', 88, 'Completed'),
(5, 103, 201, '2024-07-20', 65, 'Completed'),
(6, 103, 206, '2024-07-22', 72, 'Completed'),
(7, 104, 202, '2024-07-25', 92, 'Completed'),
(8, 104, 204, '2024-07-28', 80, 'Completed'),
(9, 105, 205, '2024-08-01', 75, 'Completed'),
(10, 106, 201, '2024-08-05', 95, 'Completed'),
(11, 106, 203, '2024-08-07', 89, 'Completed'),
(12, 107, 206, '2024-08-10', 68, 'Completed'),
(13, 108, 204, '2024-08-12', 91, 'Completed'),
(14, 109, 202, '2024-08-15', 55, 'Completed'),
(15, 109, 205, '2024-08-18', 82, 'Completed'),
(16, 110, 201, '2024-08-20', 87, 'Completed'),
(17, 110, 206, '2024-08-22', 93, 'Completed'),
(18, 101, 202, '2024-09-01', 76, 'Completed'),
(19, 105, 204, '2024-09-05', 88, 'Completed'),
(20, 108, 201, '2024-09-10', 79, 'Completed'),
(21, 111, 201, '2024-07-10', 85, 'Completed'),
(22, 111, 202, '2024-07-10', 85, 'Completed'),
(23, 111, 203, '2024-07-10', 85, 'Completed'),
(24, 111, 204, '2024-07-10', 85, 'Completed'),
(25, 111, 205, '2024-07-10', 85, 'Completed'),
(26, 111, 206, '2024-07-10', 85, 'Completed');

-- 35 FIND THE DEPARTMENT HAVING THE MAXIMUM NUMBER OF STUDENTS 
CREATE VIEW DEPARTMENTWISE_STUDENT_COUNT AS
( SELECT department_name, COUNT(*) AS TOTAL_COUNT FROM students S 
  JOIN departments D 
  ON S.department_id=D.department_id
  GROUP BY department_name
);


-- 37 FIND THE COURSE HAVING THE MAXIMUM NUMBER OF ENROLLMENTS
CREATE VIEW COURSES_ENROLLMENT_COUNT AS 
(
SELECT course_name, COUNT(*) TOTAL_ENROLLMENTS FROM courses C 
JOIN enrollments E 
ON C.course_id=E.course_id
GROUP BY course_name
);

-- 38 find the course having the highest average marks
CREATE VIEW COURSES_AVG_MARKS AS 
(
SELECT course_name, AVG(marks) AS AVG_MARKS FROM courses C 
JOIN enrollments E 
ON C.course_id=E.course_id
GROUP BY course_name
);