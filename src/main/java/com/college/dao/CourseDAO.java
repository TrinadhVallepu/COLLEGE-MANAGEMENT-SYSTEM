package com.college.dao;

import com.college.model.Course;
import com.college.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {
    
    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        String query = "SELECT c.*, d.department_name, CONCAT(f.first_name, ' ', f.last_name) AS faculty_name " +
                       "FROM courses c " +
                       "JOIN departments d ON c.department_id = d.department_id " +
                       "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Course course = new Course();
                course.setCourseId(rs.getInt("course_id"));
                course.setCourseName(rs.getString("course_name"));
                course.setCourseCode(rs.getString("course_code"));
                course.setCredits(rs.getInt("credits"));
                course.setDepartmentId(rs.getInt("department_id"));
                course.setDepartmentName(rs.getString("department_name"));
                course.setFacultyId(rs.getInt("faculty_id"));
                course.setFacultyName(rs.getString("faculty_name"));
                course.setDescription(rs.getString("description"));
                
                courses.add(course);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return courses;
    }
    
    public Course getCourseById(int courseId) {
        String query = "SELECT c.*, d.department_name, CONCAT(f.first_name, ' ', f.last_name) AS faculty_name " +
                       "FROM courses c " +
                       "JOIN departments d ON c.department_id = d.department_id " +
                       "LEFT JOIN faculty f ON c.faculty_id = f.faculty_id " +
                       "WHERE c.course_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, courseId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Course course = new Course();
                    course.setCourseId(rs.getInt("course_id"));
                    course.setCourseName(rs.getString("course_name"));
                    course.setCourseCode(rs.getString("course_code"));
                    course.setCredits(rs.getInt("credits"));
                    course.setDepartmentId(rs.getInt("department_id"));
                    course.setDepartmentName(rs.getString("department_name"));
                    course.setFacultyId(rs.getInt("faculty_id"));
                    course.setFacultyName(rs.getString("faculty_name"));
                    course.setDescription(rs.getString("description"));
                    
                    return course;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public boolean addCourse(Course course) {
        String query = "INSERT INTO courses (course_name, course_code, credits, " +
                       "department_id, faculty_id, description) " +
                       "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, course.getCourseName());
            stmt.setString(2, course.getCourseCode());
            stmt.setInt(3, course.getCredits());
            stmt.setInt(4, course.getDepartmentId());
            stmt.setInt(5, course.getFacultyId());
            stmt.setString(6, course.getDescription());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateCourse(Course course) {
        String query = "UPDATE courses SET course_name = ?, course_code = ?, credits = ?, " +
                       "department_id = ?, faculty_id = ?, description = ? WHERE course_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, course.getCourseName());
            stmt.setString(2, course.getCourseCode());
            stmt.setInt(3, course.getCredits());
            stmt.setInt(4, course.getDepartmentId());
            stmt.setInt(5, course.getFacultyId());
            stmt.setString(6, course.getDescription());
            stmt.setInt(7, course.getCourseId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteCourse(int courseId) {
        String query = "DELETE FROM courses WHERE course_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, courseId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}