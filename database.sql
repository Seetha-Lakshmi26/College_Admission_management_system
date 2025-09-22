CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name TEXT,
    dob TEXT,
    gender TEXT DEFAULT 'Not Provided',
    email TEXT,
    phone TEXT,
    address TEXT DEFAULT 'Not Provided'
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name TEXT,
    duration TEXT,
    fee INT
);

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    admission_date TEXT,
    status TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO courses VALUES (101, 'B.E CSE', '4 years', 500000);
INSERT INTO courses VALUES (102, 'BBA', '3 years', 300000);
INSERT INTO courses VALUES (103, 'B.Tech ECE', '4 years', 5500);
INSERT INTO courses VALUES (104, 'B.Tech ME', '4 years', 600000);
INSERT INTO courses VALUES (105, 'B.Tech IT', '4 years', 500000);