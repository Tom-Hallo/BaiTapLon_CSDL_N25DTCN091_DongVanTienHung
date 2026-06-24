CREATE DATABASE course_management;
USE course_management;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1,'Nguyen Van A','Nam',20),
(2,'Tran Thi B','Nu',21),
(3,'Le Van C','Nam',22),
(4,'Pham Thi D','Nu',20),
(5,'Hoang Van E','Nam',23),
(6,'Nguyen Thi F','Nu',21),
(7,'Vo Van G','Nam',22),
(8,'Do Thi H','Nu',20),
(9,'Bui Van I','Nam',24),
(10,'Dang Thi K','Nu',21);

INSERT INTO courses VALUES
(1,'Java',3500000),
(2,'Python',4000000),
(3,'MySQL',2500000),
(4,'ReactJS',4500000),
(5,'Testing',3000000);

INSERT INTO enrollments VALUES
(1,1,1,'2026-06-01',8.5),
(2,1,2,'2026-06-02',9.0),
(3,2,1,'2026-06-03',7.5),
(4,2,3,'2026-06-04',8.0),
(5,3,2,'2026-06-05',9.5),
(6,3,4,'2026-06-06',8.8),
(7,4,5,'2026-06-07',7.2),
(8,5,1,'2026-06-08',6.8),
(9,6,2,'2026-06-09',8.6),
(10,7,3,'2026-06-10',9.1),
(11,8,4,'2026-06-11',8.2),
(12,9,5,'2026-06-12',7.8),
(13,10,1,'2026-06-13',9.3),
(14,5,2,'2026-06-14',8.4),
(15,6,4,'2026-06-15',9.0);

-- Câu 1
SELECT *
FROM students;

-- Câu 2
SELECT
    full_name AS 'Tên sinh viên',
    age AS 'Tuổi'
FROM students;

-- Câu 3
UPDATE students
SET age = 21
WHERE student_id = 1;

-- Câu 4
DELETE FROM enrollments
WHERE enrollment_id = 15;

-- Câu 5
SELECT COUNT(*) AS total_student
FROM students;

-- Câu 6
SELECT MAX(score) AS max_score,  MIN(score) AS min_score, AVG(score) AS avg_score
FROM enrollments;

-- Câu 7
SELECT SUM(tuition_fee) AS total_fee
FROM courses;

-- Câu 8
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 9
SELECT  c.course_name, AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 10
SELECT c.course_name,  COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2;

-- Câu 11
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MAX(score)
    FROM enrollments
);

-- Câu 12
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MIN(score)
    FROM enrollments
);

-- Câu 13
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score > ( SELECT AVG(score) FROM enrollments );

-- Câu 14
SELECT *
FROM courses
WHERE tuition_fee = ( SELECT MAX(tuition_fee)  FROM courses );

-- Câu 15
SELECT s.full_name, c.course_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON c.course_id = e.course_id;

-- Câu 16
SELECT s.full_name, c.course_name, e.enroll_date
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON c.course_id = e.course_id;

-- Câu 17
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 18
SELECT c.course_name, AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 19
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- Câu 20
SELECT s.full_name, COUNT(e.course_id) AS total_course
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_course DESC
LIMIT 1;

-- Câu 21
SELECT s.full_name,c.course_name,  e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON c.course_id = e.course_id
WHERE e.score > ( SELECT AVG(score) FROM enrollments WHERE course_id = e.course_id);