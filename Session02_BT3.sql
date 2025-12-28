CREATE DATABASE session02_b3;
USE session02_b3;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);
CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100),
    credits INT CHECK (credits > 0)
);