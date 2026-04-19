CREATE DATABASE MiniProjectss4;
USE MiniProjectss4;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    teacher_id VARCHAR(10),
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) REFERENCES Enrollment(student_id, course_id)
);

INSERT INTO Student (student_id, full_name, birth_date, email)
VALUES
	('S001', 'Nguyen Van A', '2004-05-10', 'a@gmail.com'),
	('S002', 'Tran Thi B', '2003-08-12', 'b@gmail.com'),
	('S003', 'Le Van C', '2004-01-20', 'c@gmail.com'),
	('S004', 'Pham Thi D', '2002-11-05', 'd@gmail.com'),
	('S005', 'Hoang Van E', '2003-06-18', 'e@gmail.com');

INSERT INTO Teacher (teacher_id, full_name, email)
VALUES
	('T001', 'Dr. Nguyen', 'nguyen@uni.edu'),
	('T002', 'Dr. Tran', 'tran@uni.edu'),
	('T003', 'Dr. Le', 'le@uni.edu'),
	('T004', 'Dr. Pham', 'pham@uni.edu'),
	('T005', 'Dr. Hoang', 'hoang@uni.edu');

INSERT INTO Course (course_id, course_name, description, total_sessions, teacher_id)
VALUES
	('C001', 'Database', 'Hoc ve SQL', 20, 'T001'),
	('C002', 'Java', 'Lap trinh Java', 25, 'T002'),
	('C003', 'Web', 'HTML CSS JS', 15, 'T003'),
	('C004', 'Python', 'Lap trinh Python', 30, 'T004'),
	('C005', 'AI', 'Tri tue nhan tao', 40, 'T005');

INSERT INTO Enrollment (student_id, course_id, enroll_date)
VALUES
	('S001', 'C001', CURRENT_DATE),
	('S001', 'C002', CURRENT_DATE),
	('S002', 'C001', CURRENT_DATE),
	('S003', 'C003', CURRENT_DATE),
	('S004', 'C004', CURRENT_DATE);
    
INSERT INTO Score (student_id, course_id, midterm_score, final_score)
VALUES
	('S001', 'C001', 8.5, 9.0),
	('S001', 'C002', 7.0, 8.0),
	('S002', 'C001', 6.5, 7.5),
	('S003', 'C003', 9.0, 9.5),
	('S004', 'C004', 5.5, 6.0);
    
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 'S001';

UPDATE Course
SET description = 'Hoc SQL tu co ban den nang cao'
WHERE course_id = 'C001';

UPDATE Score
SET final_score = 9.5
WHERE student_id = 'S001' AND course_id = 'C001';

DELETE FROM Score
WHERE student_id = 'S004' AND course_id = 'C004';

DELETE FROM Enrollment
WHERE student_id = 'S004' AND course_id = 'C004';

SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Score;