-- Online Academy Management System
-- Step 4: queries
-- queries 1 to 13 only read data
-- queries 14 to 20 change data (run files 01, 02 and 03 again to reset)

USE online_academy;


-- 1. show all students sorted by last name
SELECT *
FROM students
ORDER BY last_name, first_name;


-- 2. courses that cost less than 150, cheapest first
SELECT course_name, price, duration
FROM courses
WHERE price < 150
ORDER BY price;


-- 3. courses with the name of the instructor
SELECT c.course_id, c.course_name, c.price,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;


-- 4. students enrolled in the Python course
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       e.enrollment_date, e.status
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Introduction to Python Programming'
ORDER BY e.enrollment_date;


-- 5. all courses taken by student number 1
SELECT c.course_name, e.enrollment_date, e.status
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.course_id
WHERE e.student_id = 1;


-- 6. enrollment and payment details for every enrollment
SELECT e.enrollment_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       e.status,
       p.amount,
       p.payment_date,
       p.payment_status
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN payments p ON e.enrollment_id = p.enrollment_id
ORDER BY e.enrollment_id;


-- 7. number of students in each course
-- LEFT JOIN so a course with no students still shows 0
SELECT c.course_name, COUNT(e.enrollment_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;


-- 8. top 3 most popular courses (cancelled enrollments are not counted)
SELECT c.course_name, COUNT(e.enrollment_id) AS total_students
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
WHERE e.status <> 'Cancelled'
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC, c.course_name
LIMIT 3;


-- 9. number of courses for each instructor
SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       COUNT(c.course_id) AS total_courses
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.first_name, i.last_name
ORDER BY total_courses DESC;


-- 10. total money received (only paid payments)
SELECT SUM(amount) AS total_received
FROM payments
WHERE payment_status = 'Paid';


-- 11. number of payments and total amount for each payment status
SELECT payment_status, COUNT(*) AS total_payments, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;


-- 12. money received for each course
SELECT c.course_name, SUM(p.amount) AS revenue
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
INNER JOIN payments p ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Paid'
GROUP BY c.course_id, c.course_name
ORDER BY revenue DESC;


-- 13. average price of all courses
SELECT ROUND(AVG(price), 2) AS average_price
FROM courses;


-- 14. add a new student (the id is made automatically)
INSERT INTO students (first_name, last_name, email, phone, registration_date)
VALUES ('Grace', 'Lee', 'grace.lee@example.com', '+44 7700 900111', '2025-07-01');


-- 15. students who are not enrolled in any course
-- this should only show Grace Lee
SELECT s.student_id, s.first_name, s.last_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;


-- 16. enroll Grace Lee in the web development course (no payment yet)
INSERT INTO enrollments (student_id, course_id, enrollment_date, status)
VALUES ((SELECT student_id FROM students WHERE email = 'grace.lee@example.com'), 2, '2025-07-01', 'Active');

-- test: this gives a Duplicate entry error because student 1 already has course 1
-- INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES (1, 1, '2025-07-02');


-- 17. unpaid enrollments
-- no payment at all, or the payment is Pending or Failed
SELECT e.enrollment_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       c.price AS amount_due,
       IFNULL(p.payment_status, 'No payment') AS payment_status
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
LEFT JOIN payments p ON e.enrollment_id = p.enrollment_id
WHERE e.status <> 'Cancelled'
  AND (p.payment_id IS NULL OR p.payment_status IN ('Pending', 'Failed'))
ORDER BY e.enrollment_id;


-- 18. payment 4 has now been paid
UPDATE payments
SET payment_status = 'Paid', payment_date = '2025-07-05'
WHERE payment_id = 4;

SELECT * FROM payments WHERE payment_id = 4;


-- 19. change the phone number of student 7 and the price of course 3
UPDATE students
SET phone = '+44 7700 900107'
WHERE student_id = 7;

UPDATE courses
SET price = 139.00
WHERE course_id = 3;

SELECT student_id, first_name, phone FROM students WHERE student_id = 7;
SELECT course_id, course_name, price FROM courses WHERE course_id = 3;


-- 20. delete Grace Lee
-- her enrollment is deleted too because of ON DELETE CASCADE
DELETE FROM students
WHERE email = 'grace.lee@example.com';

SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(*) AS total_enrollments FROM enrollments;
