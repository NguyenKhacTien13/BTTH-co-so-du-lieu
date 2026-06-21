CREATE TABLE students(
   student_id INT PRIMARY KEY,
   full_name VARCHAR(100),
   gender VARCHAR(10),
   age INT
);

CREATE TABLE courses(
   course_id INT PRIMARY KEY,
   course_name VARCHAR(50),
   tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments(
   enrollment_id INT PRIMARY KEY,
   student_id INT,
   course_id INT,
   enroll_date DATE,
   score DECIMAL(4,2),
   FOREIGN KEY(student_id) REFERENCES students(student_id),
   FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1,'Nguyen Van A','Nam',20),
(2,'Tran Thi B','Nữ',21),
(3,'Le Van C','Nam',22),
(4,'Pham Thi D','Nữ',20),
(5,'Hoang Van E','Nam',23),
(6,'Vu Thi F','Nữ',21),
(7,'Dang Van G','Nam',22),
(8,'Bui Thi H','Nữ',20),
(9,'Do Van I','Nam',24),
(10,'Ngo Thi K','Nữ',21);

INSERT INTO courses VALUES
(1,'Java',3000000),
(2,'Python',2500000),
(3,'MySQL',2000000),
(4,'ReactJS',2800000),
(5,'Testing',1800000);

INSERT INTO enrollments VALUES
(1,1,1,'2024-01-10',8.5),
(2,2,1,'2024-01-12',7.0),
(3,3,1,'2024-01-15',9.0),
(4,4,1,'2024-01-18',6.5),
(5,5,1,'2024-01-20',8.0),
(6,1,2,'2024-02-01',9.5),
(7,2,2,'2024-02-03',7.5),
(8,6,2,'2024-02-05',8.0),
(9,7,3,'2024-02-10',6.0),
(10,8,3,'2024-02-12',7.0),
(11,3,4,'2024-03-01',8.5),
(12,9,4,'2024-03-03',9.0),
(13,10,4,'2024-03-05',7.5),
(14,5,5,'2024-03-10',8.0),
(15,9,5,'2024-03-12',6.5);

SELECT * FROM students;

SELECT full_name AS "Tên sinh viên", age AS "Tuổi"
FROM students;

UPDATE students
SET age = 23
WHERE student_id = 1;

DELETE FROM enrollments
WHERE enrollment_id = 15;

SELECT COUNT(*) AS total_students
FROM students;

SELECT MAX(score) AS highest_score,
       MIN(score) AS lowest_score,
       AVG(score) AS average_score
FROM enrollments;

SELECT SUM(tuition_fee) AS total_tuition_fee
FROM courses;

SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT c.course_name, AVG(e.score) AS average_score
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2;

SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score = (SELECT MAX(score) FROM enrollments);

SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score = (SELECT MIN(score) FROM enrollments);

SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (SELECT AVG(score) FROM enrollments);

SELECT *
FROM courses
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT s.full_name, c.course_name, e.enroll_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT c.course_name, AVG(e.score) AS average_score
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY total_student DESC
LIMIT 1;

SELECT s.full_name, COUNT(e.course_id) AS total_course
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.full_name
ORDER BY total_course DESC
LIMIT 1;

SELECT s.full_name, c.course_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(e2.score)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);