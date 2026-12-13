-- Online Academy Management System
-- Step 3: insert sample data
-- I wrote the id numbers myself so it is easy to see how the tables connect

USE online_academy;


-- 10 students
INSERT INTO students (student_id, first_name, last_name, email, phone, registration_date) VALUES
(1, 'Emma', 'Johnson', 'emma.johnson@example.com', '+44 7700 900101', '2025-01-15'),
(2, 'Liam', 'Smith', 'liam.smith@example.com', '+44 7700 900102', '2025-01-28'),
(3, 'Olivia', 'Davis', 'olivia.davis@example.com', '+44 7700 900103', '2025-02-10'),
(4, 'Noah', 'Williams', 'noah.williams@example.com', '+44 7700 900104', '2025-02-22'),
(5, 'Ava', 'Martinez', 'ava.martinez@example.com', '+44 7700 900105', '2025-03-05'),
(6, 'Ethan', 'Taylor', 'ethan.taylor@example.com', '+44 7700 900106', '2025-03-18'),
(7, 'Sophia', 'Anderson', 'sophia.anderson@example.com', NULL, '2025-04-02'),
(8, 'Lucas', 'Thomas', 'lucas.thomas@example.com', '+44 7700 900108', '2025-04-20'),
(9, 'Mia', 'Garcia', 'mia.garcia@example.com', '+44 7700 900109', '2025-05-08'),
(10, 'Omar', 'Haddad', 'omar.haddad@example.com', '+44 7700 900110', '2025-05-25');


-- 5 instructors
INSERT INTO instructors (instructor_id, first_name, last_name, email, specialization) VALUES
(1, 'Daniel', 'Carter', 'daniel.carter@onlineacademy.example', 'Software Development'),
(2, 'Sarah', 'Mitchell', 'sarah.mitchell@onlineacademy.example', 'Database Systems'),
(3, 'Priya', 'Sharma', 'priya.sharma@onlineacademy.example', 'Data Analytics'),
(4, 'Michael', 'Brown', 'michael.brown@onlineacademy.example', 'Cyber Security'),
(5, 'Laura', 'Bennett', 'laura.bennett@onlineacademy.example', 'Digital Marketing and Design');


-- 8 courses (duration is in weeks)
INSERT INTO courses (course_id, course_name, description, price, duration, instructor_id) VALUES
(1, 'Introduction to Python Programming', 'Python basics like variables, loops and functions.', 149.00, 6, 1),
(2, 'Web Development with HTML, CSS and JavaScript', 'Build simple websites with HTML, CSS and JavaScript.', 199.00, 8, 1),
(3, 'MySQL Database Fundamentals', 'Design databases and write SQL queries in MySQL.', 129.00, 5, 2),
(4, 'Data Analysis with Excel', 'Formulas, pivot tables and charts in Excel.', 99.00, 4, 3),
(5, 'Introduction to Data Science', 'Statistics, data cleaning and basic machine learning.', 249.00, 10, 3),
(6, 'Digital Marketing Essentials', 'SEO, social media and email marketing.', 119.00, 6, 5),
(7, 'Graphic Design with Canva', 'Make posters and social media posts with Canva.', 89.00, 4, 5),
(8, 'Cybersecurity Basics', 'Common online threats and how to stay safe.', 179.00, 6, 4);


-- 15 enrollments
INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, status) VALUES
(1, 1, 1, '2025-02-03', 'Completed'),
(2, 1, 3, '2025-03-10', 'Active'),
(3, 2, 1, '2025-02-15', 'Completed'),
(4, 2, 2, '2025-04-01', 'Active'),
(5, 3, 3, '2025-03-12', 'Completed'),
(6, 3, 5, '2025-05-05', 'Active'),
(7, 4, 1, '2025-03-20', 'Active'),
(8, 4, 8, '2025-04-18', 'Active'),
(9, 5, 4, '2025-04-02', 'Completed'),
(10, 5, 5, '2025-05-06', 'Active'),
(11, 6, 6, '2025-05-15', 'Active'),
(12, 7, 1, '2025-05-20', 'Active'),
(13, 8, 3, '2025-06-01', 'Active'),
(14, 9, 7, '2025-06-10', 'Cancelled'),
(15, 10, 5, '2025-06-12', 'Active');


-- 15 payments (one for each enrollment)
INSERT INTO payments (payment_id, enrollment_id, amount, payment_date, payment_status) VALUES
(1, 1, 149.00, '2025-02-03', 'Paid'),
(2, 2, 129.00, '2025-03-10', 'Paid'),
(3, 3, 149.00, '2025-02-15', 'Paid'),
(4, 4, 199.00, '2025-04-01', 'Pending'),
(5, 5, 129.00, '2025-03-12', 'Paid'),
(6, 6, 249.00, '2025-05-05', 'Paid'),
(7, 7, 149.00, '2025-03-21', 'Paid'),
(8, 8, 179.00, '2025-04-18', 'Failed'),
(9, 9, 99.00, '2025-04-02', 'Paid'),
(10, 10, 249.00, '2025-05-06', 'Pending'),
(11, 11, 119.00, '2025-05-15', 'Paid'),
(12, 12, 149.00, '2025-05-20', 'Paid'),
(13, 13, 129.00, '2025-06-01', 'Pending'),
(14, 14, 89.00, '2025-06-10', 'Refunded'),
(15, 15, 249.00, '2025-06-12', 'Paid');


-- check how many rows are in each table
SELECT 'students' AS table_name, COUNT(*) AS total_rows FROM students
UNION ALL
SELECT 'instructors', COUNT(*) FROM instructors
UNION ALL
SELECT 'courses', COUNT(*) FROM courses
UNION ALL
SELECT 'enrollments', COUNT(*) FROM enrollments
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;
