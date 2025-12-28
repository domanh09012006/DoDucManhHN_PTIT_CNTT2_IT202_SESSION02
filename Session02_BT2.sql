CREATE DATABASE session02_b2;
USE session02_b2;

CREATE TABLE Class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50),
    academic_year VARCHAR(20)
);
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE,
    class_id INT
);
ALTER TABLE Student
ADD CONSTRAINT fk_student_class
FOREIGN KEY (class_id)
REFERENCES Class(class_id);
SHOW TABLES;

