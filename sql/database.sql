create database student_task_manager;

use student_task_manager;

create table students
(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(20),
email varchar(100),
course_name varchar(100),
admission_date date
);

insert into students
(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)
values
(
'Rahul',
'Patil',
'Male',
'9824576742',
'rahul@test.com',
'Python',
CURDATE()
);

select * from students;


create table tasks 
(
  task_id int auto_increment primary key,
  task_name varchar(100) not null,
  due_date date,
  maximum_marks int not null default 100,
  task_description text
);
  
  select * from tasks;
  
  create  table attendence
(
	attendence_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendence_date DATE,
    attendence_status VARCHAR(20),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

  
 show tables;
	
 describe attendence;

ALTER TABLE attendence
ADD COLUMN remarks TEXT;

SELECT
	Students.first_name,
    students.last_name,
    attendence.attendence_date,
    attendence.attendence_status
FROM attendence
INNER JOIN students
ON attendence.student_id = students.student_id ;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks text,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

CREATE TABLE users
(
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
(
    'Prajkta',
    'prajkta@24',
    'Prajkta Shelake'
);
show tables;
