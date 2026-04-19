create database mini_project;
use mini_project;

create table students (
	student_id int primary key auto_increment,
    fullname_student varchar(100) not null,
    date_of_birth date,
    email_student varchar(100) not null unique
);

insert into students (fullname_student, date_of_birth, email_student)
values 
	('Tran Anh Quoc', '2006-11-02', 'qatran2k6@gmail.com'),
    ('Duong Thi Bich', '2007-02-03', 'bichduong2007@gmail.com'),
    ('Tran Quoc Anh', '2004-05-22', 'quocanhtran@gmail.com'),
    ('Tran Bich Anh', '2005-08-14', 'tba25@gmail.com'),
    ('Tran Quoc Bich', '2006-10-04', 'quocbich206@gmail.com');

create table teachers (
	teacher_id int auto_increment primary key,
    fullname_teacher varchar(100) not null,
    email varchar(100) not null unique
);

insert into teachers (fullname_teacher, email)
values
	('Luong Quoc Tuan', 'tuan123@gmail.com'),
    ('Pham Tuan Binh', 'binhtube2001@gmail.com'),
    ('Tran Minh Cuong', 'mcuong@gmail.com'),
    ('Nguyen Xuan Bach', 'bachkhi@gmail.com'),
    ('Tran Xuan Quỳnh', 'quynh@gmail.com');
    
create table course (
	course_id int primary key auto_increment,
    course_name varchar(100) not null,
    description text,
    total_sessions int not null,
    teacher_id int,
    foreign key (teacher_id) references teachers(teacher_id)
);

insert into course (course_name, description, total_sessions)
values 
	('CSDL', null, 16),
	('Nhập môn CNTT', 'Công nghệ thông tin (CNTT) là một lĩnh vực rộng lớn', 30),
	('Lập trình hướng đối tượng', null, 22),
	('Tiếng Anh', null, 50),
	('Lập trình hướng đối tượng', 'Làm quen với Java...', 10);

create table enrollment (
	enrollment_id int primary key auto_increment,
	student_id int not null,
    foreign key (student_id) references students(student_id),
    course_id int not null,
	foreign key (course_id) references course (course_id),
    date_enrollment datetime default current_timestamp,
    unique (student_id, course_id)
);

insert into enrollment (student_id, course_id, date_enrollment)
values 
	(1, 1, null); 

create table result (
	result_id int primary key auto_increment,
	student_id int,
    foreign key (student_id) references students(student_id),
    course_id int,
    foreign key (course_id) references course (course_id),
    midterm_score float check (midterm_score >=0 and midterm_score <= 10),
    final_score float check (final_score >=0 and final_score <= 10),
    unique (student_id, course_id)
);

insert into result (student_id, course_id, midterm_score, final_score)
values 
	(1, 3, null, null);

select * from students;
select * from teachers;
select * from course;
select * from enrollment;
select * from result;

update students
set email_student = 'bichquoc2007@gmail.com'
where student_id = 5;

update course
set description = 'English is the best'
where course_id = 4;

update result
set final_score = 7
where student_id = 1;

delete from enrollment where student_id = 1;
delete from result where student_id = 1;