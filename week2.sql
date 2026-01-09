CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    dob DATE,
    department_id INT
);
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mechanical'),
(3, 'Electrical'),
(4, 'Civil'),
(5, 'Electronics');
INSERT INTO Students VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 'Male', '2002-03-15', 1),
(2, 'Ananya Iyer', 'ananya@gmail.com', 'Female', '2001-11-22', 5),
(3, 'Rohit Verma', 'rohit@gmail.com', 'Male', '2002-07-09', 2),
(4, 'Priya Patel', 'priya@gmail.com', 'Female', '2001-05-30', 3),
(5, 'Karan Malhotra', 'karan@gmail.com', 'Male', '2002-01-18', 1),
(6, 'Sneha Kulkarni', 'sneha@gmail.com', 'Female', '2001-09-12', 4),
(7, 'Vikram Singh', 'vikram@gmail.com', 'Male', '2002-12-05', 1),
(8, 'Neha Gupta', 'neha@gmail.com', 'Female', '2001-08-27', 2),
(9, 'Arjun Reddy', 'arjun@gmail.com', 'Male', '2002-04-10', 5),
(10, 'Pooja Mehta', 'pooja@gmail.com', 'Female', '2001-02-14', 3);
ALTER TABLE Students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES Departments(department_id);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    department_id INT,
    credits INT CHECK (credits > 0),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
INSERT INTO Courses VALUES
(101, 'DBMS', 1, 4),
(102, 'Operating Systems', 1, 4),
(103, 'Thermodynamics', 2, 3),
(104, 'Circuits', 3, 3),
(105, 'Structural Engineering', 4, 4),
(106, 'Digital Electronics', 5, 3),
(107, 'Data Structures', 1, 4),
(108, 'Power Systems', 3, 3);
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Enrollments VALUES
(1,1,101,'2024-01-10'), (2,1,102,'2024-01-12'),
(3,2,106,'2024-01-11'), (4,2,107,'2024-01-15'),
(5,3,103,'2024-01-13'), (6,4,104,'2024-01-14'),
(7,5,101,'2024-01-10'), (8,5,107,'2024-01-12'),
(9,6,105,'2024-01-16'), (10,7,102,'2024-01-17'),
(11,8,103,'2024-01-18'), (12,9,106,'2024-01-19'),
(13,10,104,'2024-01-20'), (14,3,108,'2024-01-21'),
(15,4,108,'2024-01-22');
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT CHECK (marks_obtained BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Marks VALUES
(1,1,101,85),(2,1,102,78),
(3,2,106,92),(4,2,107,88),
(5,3,103,74),(6,4,104,81),
(7,5,101,90),(8,5,107,95),
(9,6,105,69),(10,7,102,76),
(11,8,103,72),(12,9,106,84),
(13,10,104,89),(14,3,108,70),
(15,4,108,77);
SELECT * FROM Students;
SELECT s.*
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';
SELECT c.course_name, d.department_name
FROM Courses c
JOIN Departments d ON c.department_id = d.department_id;
SELECT student_id
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id) > 1;
SELECT DISTINCT s.name
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks_obtained > 75;
SELECT s.name, c.course_name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id;
SELECT s.name
FROM Students s
LEFT JOIN Marks m ON s.student_id = m.student_id
WHERE m.mark_id IS NULL;
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_name;
SELECT c.course_name, AVG(m.marks_obtained) AS avg_marks
FROM Courses c
JOIN Marks m ON c.course_id = m.course_id
GROUP BY c.course_name;
