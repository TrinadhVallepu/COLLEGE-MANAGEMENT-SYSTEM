-- college_management.sql

CREATE DATABASE IF NOT EXISTS college_management;
USE college_management;

-- Departments table
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Faculty table
CREATE TABLE faculty (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    department_id INT,
    designation VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Courses table
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    credits INT NOT NULL,
    department_id INT,
    faculty_id INT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

-- Students table
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    address TEXT,
    admission_date DATE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Student_Courses junction table
CREATE TABLE student_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE KEY (student_id, course_id)
);

-- Users table for authentication
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'FACULTY', 'STUDENT') NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO departments (department_name, department_code, description) VALUES
('Computer Science', 'CS', 'Department of Computer Science and Engineering'),
('Electronics', 'EC', 'Department of Electronics and Communication'),
('Mechanical', 'ME', 'Department of Mechanical Engineering'),
('Civil', 'CE', 'Department of Civil Engineering');

INSERT INTO faculty (first_name, last_name, email, phone, department_id, designation) VALUES
('John', 'Smith', 'john.smith@college.edu', '1234567890', 1, 'Professor'),
('Sarah', 'Johnson', 'sarah.johnson@college.edu', '2345678901', 1, 'Associate Professor'),
('Michael', 'Williams', 'michael.williams@college.edu', '3456789012', 2, 'Assistant Professor'),
('Emily', 'Brown', 'emily.brown@college.edu', '4567890123', 3, 'Professor');

INSERT INTO courses (course_name, course_code, credits, department_id, faculty_id, description) VALUES
('Data Structures', 'CS101', 4, 1, 1, 'Introduction to data structures and algorithms'),
('Database Systems', 'CS201', 4, 1, 2, 'Fundamentals of database management systems'),
('Digital Electronics', 'EC101', 3, 2, 3, 'Basic concepts of digital electronics'),
('Thermodynamics', 'ME101', 4, 3, 4, 'Principles of thermodynamics');

INSERT INTO students (first_name, last_name, email, phone, date_of_birth, address, admission_date, department_id) VALUES
('Alice', 'Johnson', 'alice.johnson@student.edu', '5678901234', '2000-05-15', '123 Main St, City', '2020-08-01', 1),
('Bob', 'Smith', 'bob.smith@student.edu', '6789012345', '2001-03-22', '456 Oak Ave, Town', '2021-08-01', 1),
('Charlie', 'Brown', 'charlie.brown@student.edu', '7890123456', '2000-11-10', '789 Pine Rd, Village', '2020-08-01', 2),
('Diana', 'Wilson', 'diana.wilson@student.edu', '8901234567', '2001-07-08', '321 Elm St, County', '2021-08-01', 3);

INSERT INTO student_courses (student_id, course_id, enrollment_date) VALUES
(1, 1, '2020-08-15'),
(1, 2, '2020-08-15'),
(2, 1, '2021-08-15'),
(2, 2, '2021-08-15'),
(3, 3, '2020-08-15'),
(4, 4, '2021-08-15');

INSERT INTO users (username, password, role, email) VALUES
('admin', 'admin123', 'ADMIN', 'admin@college.edu'),
('john.smith', 'password123', 'FACULTY', 'john.smith@college.edu'),
('alice.johnson', 'student123', 'STUDENT', 'alice.johnson@student.edu');