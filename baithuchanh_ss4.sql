drop database OnlineLearningSystem;
create database OnlineLearningSystem;
use OnlineLearningSystem;

drop table students;
create table students (
	student_id int primary key auto_increment,
    student_fullname varchar(255) not null,
    student_datebirth date not null,
    student_email varchar(255) not null unique
);

drop table instructors;
create table  instructors (
	instructor_id int primary key auto_increment,
    instructor_name varchar(255) not null,
	instructor_email varchar(255) not null
);

drop table courses;
create table courses (
	course_id int primary key auto_increment,
    course_name varchar(255) not null,
    note text,
    course_number int check(course_number > 0),
    instructor_id int,
    foreign key (instructor_id) references instructors (instructor_id)
);

drop table enrollments;
create table enrollments (
	enrollment_id int primary key auto_increment,
    course_id int,
    student_id int,
    enroll_date date,
    foreign key (course_id) references courses (course_id),
    foreign key (student_id) references students (student_id)
);

drop table result;
create table result(
	result_id int primary key auto_increment,
    middle_score decimal(4, 2) check (middle_score >= 0 and middle_score <= 10),
    final_score decimal(4, 2) check (final_score >= 0 and final_score <= 10),
	student_id int,
	course_id int,
    foreign key (student_id) references students(student_id),
	foreign key (course_id) references courses (course_id),
    unique(student_id, course_id)
);

-- 1. Thêm giảng viên
INSERT INTO instructors (instructor_name, instructor_email) 
VALUES 
	('Nguyen Van A', 'anv@gmail.com'),
	('Le Thi B', 'blt@gmail.com'),
	('Tran Van C', 'ctv@gmail.com'),
	('Pham Minh D', 'dpm@gmail.com'),
	('Hoang Thi E', 'eht@gmail.com');

-- 2. Thêm sinh viên
INSERT INTO students (student_fullname, student_datebirth, student_email) 
VALUES 
	('Nguyen Van Hung', '2005-05-15', 'hungnv@gmail.com'),
	('Le Thu Ha', '2005-09-20', 'halt@gmail.com'),
	('Tran Minh Quan', '2004-03-10', 'quantm@gmail.com'),
	('Pham Thanh Thao', '2005-11-25', 'thaopt@gmail.com'),
	('Hoang Duc Anh', '2004-07-05', 'anhhd@gmail.com');

-- 3. Thêm khóa học (Giả định ID giảng viên từ 1-5)
INSERT INTO courses (course_name, note, course_number, instructor_id) 
VALUES 
	('Java Programming', 'Basic to Advanced Java', 101, 1),
	('Web Development', 'HTML, CSS, JavaScript', 102, 2),
	('Database System', 'SQL Server and MySQL', 103, 3),
	('Japanese N5', 'Basic Japanese for beginners', 104, 4),
	('Data Structures', 'Algorithms and Logic', 105, 5);

-- 4. Thêm lượt đăng ký học (Enrollment)
INSERT INTO enrollments (course_id, student_id, enroll_date) 
VALUES 
	(1, 1, '2026-04-01'),
	(2, 2, '2026-04-02'),
	(3, 3, '2026-04-03'),
	(4, 4, '2026-04-04'),
	(5, 5, '2026-04-05');

-- 5. Thêm kết quả học tập (Result)
INSERT INTO result (middle_score, final_score, student_id, course_id) 
VALUES 
	(8.5, 9.0, 1, 1),
	(7.0, 8.0, 2, 2),
	(9.0, 6.5, 3, 3),
	(6.0, 7.5, 4, 4),
	(8.0, 8.5, 5, 5);

-- Cập nhật email cho một sinh viên
UPDATE students 
SET student_email = 'hung_new_email@gmail.com' 
WHERE student_id = 1;

-- Cập nhật mô tả cho một khóa họ
UPDATE courses 
SET note = 'Chuyên sâu về React và Node.js' 
WHERE course_id = 2;

-- Cập nhật điểm cuối kỳ cho một sinh viên
UPDATE result 
SET final_score = 9.5 
WHERE student_id = 3 AND course_id = 3;

-- Xóa kết quả học tập trước khi xóa đăng ký học (để tránh lỗi ràng buộc nếu cần)
DELETE FROM result 
WHERE student_id = 4 AND course_id = 4;

-- Xóa một lượt đăng ký học không hợp lệ
DELETE FROM enrollments 
WHERE enrollment_id = 4;

/* Truy vấn duwx liệu (SELECT)
   Giải thích ký hiệu Alias (Biệt danh):
   s = students, c = courses, i = instructors, e = enrollments, r = result
*/

-- 1. Lấy danh sách tất cả sinh viên
SELECT student_id, student_fullname, student_datebirth, student_email 
FROM students;

-- 2. Lấy danh sách giảng viên
SELECT instructor_id, instructor_name, instructor_email 
FROM instructors;

-- 3. Lấy danh sách các khóa học
SELECT course_id, course_name, course_number, note 
FROM courses;

-- 4. Lấy thông tin các lượt đăng ký khóa học (Dùng JOIN)
SELECT 
    e.enrollment_id, 
    s.student_fullname, 
    c.course_name, 
    e.enroll_date
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.student_id -- Nối tại điểm chung là ID sinh viên
JOIN courses AS c ON e.course_id = c.course_id; -- Nối tại điểm chung là ID khóa học

-- 5. Lấy thông tin các lần đánh giá kết quả (Dùng JOIN)
SELECT 
    r.result_id, 
    s.student_fullname, 
    c.course_name, 
    r.middle_score, 
    r.final_score
FROM result AS r
JOIN students AS s ON r.student_id = s.student_id
JOIN courses AS c ON r.course_id = c.course_id;