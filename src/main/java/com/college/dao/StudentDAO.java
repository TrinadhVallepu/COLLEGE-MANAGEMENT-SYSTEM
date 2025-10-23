package com.college.dao;

import com.college.model.Student;
import com.college.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public List<Student> getAllStudents() {
        
        List<Student> students = new ArrayList<>();
        String query = "SELECT s.*, d.department_name FROM students s " +
                       "JOIN departments d ON s.department_id = d.department_id";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            
            System.out.println("Connected to DB: " + (conn != null));
            
            while (rs.next()) {
                Student student = new Student();
                student.setStudentId(rs.getInt("student_id"));
                student.setFirstName(rs.getString("first_name"));
                student.setLastName(rs.getString("last_name"));
                student.setEmail(rs.getString("email"));
                student.setPhone(rs.getString("phone"));
                student.setDateOfBirth(rs.getDate("date_of_birth"));
                student.setAddress(rs.getString("address"));
                student.setAdmissionDate(rs.getDate("admission_date"));
                student.setDepartmentId(rs.getInt("department_id"));
                student.setDepartmentName(rs.getString("department_name"));
                
                students.add(student);
            }
            
            System.out.println("Students found: " + students.size());
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return students;
    }
    
    public Student getStudentById(int studentId) {
        String query = "SELECT s.*, d.department_name FROM students s " +
                       "JOIN departments d ON s.department_id = d.department_id " +
                       "WHERE s.student_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, studentId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Student student = new Student();
                    student.setStudentId(rs.getInt("student_id"));
                    student.setFirstName(rs.getString("first_name"));
                    student.setLastName(rs.getString("last_name"));
                    student.setEmail(rs.getString("email"));
                    student.setPhone(rs.getString("phone"));
                    student.setDateOfBirth(rs.getDate("date_of_birth"));
                    student.setAddress(rs.getString("address"));
                    student.setAdmissionDate(rs.getDate("admission_date"));
                    student.setDepartmentId(rs.getInt("department_id"));
                    student.setDepartmentName(rs.getString("department_name"));
                    
                    return student;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public boolean addStudent(Student student) {
        String query = "INSERT INTO students (first_name, last_name, email, phone, " +
                       "date_of_birth, address, admission_date, department_id) " +
                       "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, student.getFirstName());
            stmt.setString(2, student.getLastName());
            stmt.setString(3, student.getEmail());
            stmt.setString(4, student.getPhone());
            stmt.setDate(5, new java.sql.Date(student.getDateOfBirth().getTime()));
            stmt.setString(6, student.getAddress());
            stmt.setDate(7, new java.sql.Date(student.getAdmissionDate().getTime()));
            stmt.setInt(8, student.getDepartmentId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateStudent(Student student) {
        String query = "UPDATE students SET first_name = ?, last_name = ?, email = ?, " +
                       "phone = ?, date_of_birth = ?, address = ?, admission_date = ?, " +
                       "department_id = ? WHERE student_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, student.getFirstName());
            stmt.setString(2, student.getLastName());
            stmt.setString(3, student.getEmail());
            stmt.setString(4, student.getPhone());
            stmt.setDate(5, new java.sql.Date(student.getDateOfBirth().getTime()));
            stmt.setString(6, student.getAddress());
            stmt.setDate(7, new java.sql.Date(student.getAdmissionDate().getTime()));
            stmt.setInt(8, student.getDepartmentId());
            stmt.setInt(9, student.getStudentId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteStudent(int studentId) {
        String query = "DELETE FROM students WHERE student_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, studentId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}