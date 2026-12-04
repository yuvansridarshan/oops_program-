-- Yuvan Sri Darshan SA
-- 2117250020532
-- Database used by Exp 11 (JDBC)

CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE IF NOT EXISTS students (
    id         INT PRIMARY KEY,
    name       VARCHAR(50),
    department VARCHAR(20)
);

INSERT INTO students (id, name, department) VALUES
    (101, 'Yuvan Sri Darshan SA', 'CSE'),
    (102, 'Sample Student', 'AI');
