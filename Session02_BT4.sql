CREATE DATABASE session02_b4;
USE session02_b4;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);
CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100),
    credits INT CHECK (credits > 0)
);
CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);