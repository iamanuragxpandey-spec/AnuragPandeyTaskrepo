create database lms_db ;
use lms_db;

-- 1 student
create table students(
student_id int primary key,
first_name VARCHAR(50),
last_name varchar(50),
email varchar(100),
registration_data date,
country varchar(50)
);

create table instructors(
instructor_id int primary key,
instructor_name varchar(100),
specialization varchar(100),
joining_date date
);

create table courses(
course_id int primary key,
course_name varchar(100),
category varchar(50),
course_fee decimal(10,2),
instructor_id int,
foreign key(instructor_id) references Instructors(instructor_id));


create table Enrollments(
enrollment_id INT PRIMARY KEY auto_increment,
student_id int,
course_id int,
enrollment_date DATE,
completion_status VARCHAR(20),
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);

CREATE TABLE Assignments (
assignment_id INT PRIMARY KEY,
course_id INT,
assignment_title VARCHAR(100),
max_marks INT,
due_date DATE,
FOREIGN KEY (course_id) REFERENCES Courses (course_id));
 
 

 CREATE TABLE Assignment_Submissions 
 ( submission_id INT PRIMARY KEY, 
 assignment_id INT, student_id INT,
 marks_obtained INT,submission_date DATE,
 FOREIGN KEY (assignment_id) REFERENCES Assignments(assignment_id), 
 FOREIGN KEY (student_id) REFERENCES Students(student_id));
 
 
 
CREATE TABLE Payments
 ( payment_id INT PRIMARY KEY,
 student_id INT,
 amount_paid DECIMAL(10,2),
 payment_date DATE,
 payment_method VARCHAR(20),
 FOREIGN KEY (student_id) REFERENCES Students (student_id)
 );
 
 INSERT INTO Students (student_id,first_name, 
last_name, email, registration_data, country) VALUES
(1,'Aarav','Sharma','aarav@gmail.com','2025-01-10','Nepal'),

(2,'Sita','Karki','sita@gmail.com','2025-01-12','Nepal'),

(3,'Rohan','Gupta','rohan@gmail.com','2025-01-15','India'),

(4,'Priya','Singh','priya@gmail.com','2025-01-18','India'),

(5,'John','Smith','john@gmail.com','2025-01-20','USA'),

(6,'Emma','Brown','emma@gmail.com','2025-01-22','UK'),

(7,'Ankit','Sigdel','ankit@gmail.com','2025-01-25','Nepal'),

(8,'Om Prakash','Sigdel','om@gmail.com','2025-01-28','Nepal'),

(9,'Rajesh','Adhikari','rajesh@gmail.com','2025-02-01','Nepal'),

(10,'Nabin','Bista','nabin@gmail.com','2025-02-03','Nepal'),

(11,'Suman','KC','suman@gmail.com','2025-02-05','Nepal'),

(12,'Aayush','Thapa','aayush@gmail.com','2025-02-07','Nepal'),

(13,'Krishna','Rai','krishna@gmail.com','2025-02-09','Nepal'),

(14,'Bikash','Shah','bikash@gmail.com','2025-02-11','Nepal'),

(15,'Riya','Pandey','riya@gmail.com','2025-02-13','India'),

(16,'Sneha','Joshi','sneha@gmail.com','2025-02-15','India'),

(17,'David','Wilson','david@gmail.com','2025-02-17','USA'),

(18,'Sophia','Miller','sophia@gmail.com','2025-02-19','Canada'),

(19,'Hari','Bhandari','hari@gmail.com','2025-02-21','Nepal'),

(20,'Alisha','Gurung','alisha@gmail.com','2025-02-23','Nepal');

INSERT INTO Instructors VALUES
(1,'Ram Thapa','Database','2023-01-10'),
(2,'Suresh Sharma','Java','2023-02-15'),
(3,'Anita Karki','Python','2023-03-20'),
(4,'Bina Shrestha','Web Development','2023-04-12'),
(5,'Raj Patel','Data Science','2023-05-18'),
(6,'John Carter','Networking','2023-06-11'),
(7,'Emily Davis','Cyber Security','2023-07-05'),
(8,'Michael Scott','Cloud Computing','2023-08-01');
INSERT INTO Courses VALUES
(101,'Database Management System','Database',7000,1),
(102,'Java Programming','Programming',8000,2),
(103,'Python Programming','Programming',7500,3),
(104,'HTML and CSS','Web',5000,4),
(105,'JavaScript','Web',6000,4),
(106,'Machine Learning','Data Science',12000,5),
(107,'Data Analytics','Data Science',10000,5),
(108,'Computer Networks','Networking',8500,6),
(109,'Ethical Hacking','Security',13000,7),
(110,'Cloud Computing','Cloud',11000,8),
(111,'Operating System','System',7000,1),
(112,'Advanced Java','Programming',9500,2),
(113,'Django Framework','Programming',9000,3),
(114,'React JS','Web',9500,4),
(115,'AWS Fundamentals','Cloud',14000,8);

INSERT INTO Enrollments(student_id,course_id,enrollment_date,completion_status) VALUES

(1,101,'2025-03-01','Completed'),
(1,102,'2025-03-02','In Progress'),

(2,103,'2025-03-03','Completed'),
(2,104,'2025-03-04','In Progress'),

(3,105,'2025-03-05','Completed'),
(3,106,'2025-03-06','In Progress'),

(4,107,'2025-03-07','Completed'),
(4,108,'2025-03-08','Completed'),

(5,109,'2025-03-09','In Progress'),
(5,110,'2025-03-10','Completed'),

(6,111,'2025-03-11','Completed'),
(6,112,'2025-03-12','In Progress'),

(7,113,'2025-03-13','Completed'),
(7,114,'2025-03-14','Completed'),

(8,115,'2025-03-15','In Progress'),
(8,101,'2025-03-16','Completed'),

(9,102,'2025-03-17','Completed'),
(9,103,'2025-03-18','In Progress'),

(10,104,'2025-03-19','Completed'),
(10,105,'2025-03-20','Completed'),

(11,106,'2025-03-21','In Progress'),
(11,107,'2025-03-22','Completed'),

(12,108,'2025-03-23','Completed'),
(12,109,'2025-03-24','In Progress'),

(13,110,'2025-03-25','Completed'),
(13,111,'2025-03-26','Completed'),

(14,112,'2025-03-27','In Progress'),
(14,113,'2025-03-28','Completed'),

(15,114,'2025-03-29','Completed'),
(15,115,'2025-03-30','In Progress'),

(16,101,'2025-04-01','Completed'),
(16,102,'2025-04-02','Completed'),

(17,103,'2025-04-03','In Progress'),
(17,104,'2025-04-04','Completed'),

(18,105,'2025-04-05','Completed'),
(18,106,'2025-04-06','In Progress'),

(19,107,'2025-04-07','Completed'),
(19,108,'2025-04-08','Completed'),

(20,109,'2025-04-09','In Progress'),
(20,110,'2025-04-10','Completed'),

(1,111,'2025-04-11','Completed'),
(2,112,'2025-04-12','In Progress'),

(3,113,'2025-04-13','Completed'),
(4,114,'2025-04-14','Completed'),

(5,115,'2025-04-15','In Progress'),
(6,101,'2025-04-16','Completed'),

(7,102,'2025-04-17','Completed'),
(8,103,'2025-04-18','Completed');

INSERT INTO Assignments VALUES

(1,101,'SQL Basics',100,'2025-05-01'),
(2,101,'Normalization',100,'2025-05-02'),

(3,102,'Java Basics',100,'2025-05-03'),
(4,102,'OOP Concepts',100,'2025-05-04'),

(5,103,'Python Variables',100,'2025-05-05'),
(6,103,'Functions',100,'2025-05-06'),

(7,104,'HTML Page',80,'2025-05-07'),
(8,104,'CSS Layout',80,'2025-05-08'),

(9,105,'DOM Manipulation',100,'2025-05-09'),
(10,105,'Events',100,'2025-05-10'),

(11,106,'Regression',120,'2025-05-11'),
(12,106,'Classification',120,'2025-05-12'),

(13,107,'Data Cleaning',100,'2025-05-13'),
(14,107,'Visualization',100,'2025-05-14'),

(15,108,'OSI Model',100,'2025-05-15'),
(16,108,'TCP/IP',100,'2025-05-16'),

(17,109,'Pen Testing',120,'2025-05-17'),
(18,109,'Kali Linux',120,'2025-05-18'),

(19,110,'Cloud Basics',100,'2025-05-19'),
(20,110,'Virtualization',100,'2025-05-20'),

(21,111,'Process Scheduling',100,'2025-05-21'),
(22,111,'Deadlock',100,'2025-05-22'),

(23,112,'Advanced OOP',100,'2025-05-23'),
(24,112,'Collections',100,'2025-05-24'),

(25,113,'Django Models',100,'2025-05-25'),
(26,113,'Views',100,'2025-05-26'),

(27,114,'React Components',100,'2025-05-27'),
(28,114,'Hooks',100,'2025-05-28'),

(29,115,'EC2',120,'2025-05-29'),
(30,115,'S3',120,'2025-05-30');

INSERT INTO Assignment_Submissions
(submission_id,assignment_id,student_id,marks_obtained,submission_date)
VALUES

(1,1,1,85,'2025-05-02'),
(2,2,1,88,'2025-05-03'),
(3,3,2,90,'2025-05-04'),
(4,4,2,84,'2025-05-05'),
(5,5,3,92,'2025-05-06'),
(6,6,3,87,'2025-05-07'),
(7,7,4,76,'2025-05-08'),
(8,8,4,79,'2025-05-09'),
(9,9,5,91,'2025-05-10'),
(10,10,5,86,'2025-05-11'),

(11,11,6,94,'2025-05-12'),
(12,12,6,89,'2025-05-13'),
(13,13,7,82,'2025-05-14'),
(14,14,7,88,'2025-05-15'),
(15,15,8,90,'2025-05-16'),
(16,16,8,85,'2025-05-17'),
(17,17,9,96,'2025-05-18'),
(18,18,9,92,'2025-05-19'),
(19,19,10,84,'2025-05-20'),
(20,20,10,86,'2025-05-21'),

(21,21,11,88,'2025-05-22'),
(22,22,11,91,'2025-05-23'),
(23,23,12,83,'2025-05-24'),
(24,24,12,89,'2025-05-25'),
(25,25,13,90,'2025-05-26'),
(26,26,13,87,'2025-05-27'),
(27,27,14,92,'2025-05-28'),
(28,28,14,90,'2025-05-29'),
(29,29,15,110,'2025-05-30'),
(30,30,15,112,'2025-05-31'),

(31,1,16,86,'2025-06-01'),
(32,2,16,89,'2025-06-02'),
(33,3,17,84,'2025-06-03'),
(34,4,17,91,'2025-06-04'),
(35,5,18,95,'2025-06-05'),
(36,6,18,88,'2025-06-06'),
(37,7,19,78,'2025-06-07'),
(38,8,19,82,'2025-06-08'),
(39,9,20,89,'2025-06-09'),
(40,10,20,87,'2025-06-10'),

(41,11,1,108,'2025-06-11'),
(42,12,2,110,'2025-06-12'),
(43,13,3,85,'2025-06-13'),
(44,14,4,88,'2025-06-14'),
(45,15,5,92,'2025-06-15'),
(46,16,6,86,'2025-06-16'),
(47,17,7,114,'2025-06-17'),
(48,18,8,111,'2025-06-18'),
(49,19,9,90,'2025-06-19'),
(50,20,10,93,'2025-06-20'),

(51,21,11,87,'2025-06-21'),
(52,22,12,91,'2025-06-22'),
(53,23,13,88,'2025-06-23'),
(54,24,14,84,'2025-06-24'),
(55,25,15,90,'2025-06-25'),
(56,26,16,89,'2025-06-26'),
(57,27,17,95,'2025-06-27'),
(58,28,18,92,'2025-06-28'),
(59,29,19,118,'2025-06-29'),
(60,30,20,116,'2025-06-30'),

(61,1,2,84,'2025-07-01'),
(62,2,3,86,'2025-07-02'),
(63,3,4,88,'2025-07-03'),
(64,4,5,90,'2025-07-04'),
(65,5,6,91,'2025-07-05'),
(66,6,7,85,'2025-07-06'),
(67,7,8,77,'2025-07-07'),
(68,8,9,81,'2025-07-08'),
(69,9,10,92,'2025-07-09'),
(70,10,11,88,'2025-07-10'),

(71,11,12,112,'2025-07-11'),
(72,12,13,115,'2025-07-12'),
(73,13,14,87,'2025-07-13'),
(74,14,15,89,'2025-07-14'),
(75,15,16,94,'2025-07-15'),
(76,16,17,90,'2025-07-16'),
(77,17,18,118,'2025-07-17'),
(78,18,19,116,'2025-07-18'),
(79,19,20,95,'2025-07-19'),
(80,20,1,93,'2025-07-20');

INSERT INTO Payments VALUES

(1,1,7000,'2025-03-01','eSewa'),
(2,2,8000,'2025-03-02','Khalti'),
(3,3,12000,'2025-03-03','Card'),
(4,4,8500,'2025-03-04','Bank'),

(5,5,13000,'2025-03-05','eSewa'),
(6,6,9500,'2025-03-06','Khalti'),
(7,7,9000,'2025-03-07','Card'),
(8,8,14000,'2025-03-08','Bank'),

(9,9,8000,'2025-03-09','eSewa'),
(10,10,6000,'2025-03-10','Khalti'),

(11,11,12000,'2025-03-11','Card'),
(12,12,13000,'2025-03-12','Bank'),

(13,13,11000,'2025-03-13','eSewa'),
(14,14,9500,'2025-03-14','Khalti'),

(15,15,14000,'2025-03-15','Card'),
(16,16,7000,'2025-03-16','Bank'),

(17,17,7500,'2025-03-17','eSewa'),
(18,18,12000,'2025-03-18','Khalti'),

(19,19,8500,'2025-03-19','Card'),
(20,20,13000,'2025-03-20','Bank'),

(21,1,8000,'2025-04-01','eSewa'),
(22,2,9000,'2025-04-02','Khalti'),

(23,3,9500,'2025-04-03','Card'),
(24,4,10000,'2025-04-04','Bank'),

(25,5,14000,'2025-04-05','eSewa'),
(26,6,8500,'2025-04-06','Khalti'),

(27,7,9000,'2025-04-07','Card'),
(28,8,11000,'2025-04-08','Bank'),

(29,9,7000,'2025-04-09','eSewa'),
(30,10,6000,'2025-04-10','Khalti'),

(31,11,12000,'2025-04-11','Card'),
(32,12,13000,'2025-04-12','Bank'),

(33,13,9500,'2025-04-13','eSewa'),
(34,14,10000,'2025-04-14','Khalti'),

(35,15,14000,'2025-04-15','Card'),
(36,16,7000,'2025-04-16','Bank'),

(37,17,8000,'2025-04-17','eSewa'),
(38,18,9000,'2025-04-18','Khalti'),

(39,19,8500,'2025-04-19','Card'),
(40,20,11000,'2025-04-20','Bank');


SELECT DISTINCT
s.student_id, s.first_name, s.last_name,
p.amount_paid FROM Students s JOIN Payments p ON s.student_id = p.student_id
WHERE p.amount_paid >
(
SELECT AVG(amount_paid)
FROM Payments
);


SELECT
course_id, course_name, category, course_fee FROM Courses
WHERE course_fee >
( SELECT AVG(course_fee) FROM Courses )
ORDER BY course_fee DESC;


-- Find instructors teaching the most expensive course.
SELECT i.instructor_id, i.instructor_name, c.course_name, c.course_fee
FROM Instructors i JOIN Courses c ON i.instructor_id = c.instructor_id WHERE c.course_fee =
( SELECT MAX(course_fee) FROM Courses );
 
 
 -- Q.4 Find students who enrolled in the course with the highest fee.

SELECT DISTINCT
s.student_id, s.first_name, s.last_name, c.course_name, c.course_fee

from Students s join Enrollments e on s.student_id = e.student_id
join Courses c on e.course_id = c.course_id
where c.course_fee = (select MAX(course_fee)from Courses);


-- Q.5 Find assignments whose maximum marks are greater than the average maximum marks


select assignment_id , assignment_title , max_marks 
from Assignments
where max_marks > ( select avg (max_marks) from Assignments) 
order by  max_marks desc;

-- IN and NOT IN Subqueries  -- Find students who have submitted at least one assignment.

SELECT student_id , first_name,last_name,email
FROM Students
WHERE student_id IN
( SELECT DISTINCT student_id FROM Assignment_Submissions);

SELECT student_id, first_name, last_name,email
FROM Students
WHERE student_id NOT IN ( SELECT student_id FROM Assignment_Submissions );

SELECT course_id, course_name, category, course_fee
FROM Courses
WHERE course_id IN ( SELECT DISTINCT course_id FROM Enrollments );

SELECT
course_id,
course_name,
category,
course_fee

FROM Courses

WHERE course_id NOT IN
(
SELECT DISTINCT course_id
FROM Enrollments
);
INSERT INTO Instructors VALUES (9,'Test Instructor','AI','2024-01-01');
SELECT
instructor_id,
instructor_name,
specialization,
joining_date

FROM Instructors

WHERE instructor_id NOT IN
(
SELECT DISTINCT instructor_id
FROM Courses
WHERE instructor_id IS NOT NULL
);


SELECT
s.student_id,
s.first_name,
s.last_name

FROM Students s

WHERE (
    SELECT SUM(p.amount_paid)
    FROM Payments p
    WHERE p.student_id = s.student_id
) >
(
    SELECT AVG(total_payment)
    FROM (
        SELECT SUM(amount_paid) AS total_payment
        FROM Payments
        GROUP BY student_id
    ) AS student_totals
);