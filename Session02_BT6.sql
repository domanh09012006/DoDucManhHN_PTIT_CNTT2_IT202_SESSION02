CREATE DATABASE session02_b6;
USE session02_b6;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);
CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);
CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100),
    credits INT CHECK (credits > 0),
    teacher_id INT,

    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);
CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
CREATE TABLE Score (
    student_id INT,
    subject_id INT,
    process_score decimal CHECK (process_score >= 0 AND process_score <= 10),
    final_score decimal CHECK (final_score >= 0 AND final_score <= 10),

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
