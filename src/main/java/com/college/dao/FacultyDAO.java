package com.college.dao;

import com.college.model.Faculty;
import com.college.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FacultyDAO {
    
    public List<Faculty> getAllFaculty() {
        List<Faculty> facultyList = new ArrayList<>();
        String query = "SELECT f.*, d.department_name FROM faculty f " +
                       "JOIN departments d ON f.department_id = d.department_id";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Faculty faculty = new Faculty();
                faculty.setFacultyId(rs.getInt("faculty_id"));
                faculty.setFirstName(rs.getString("first_name"));
                faculty.setLastName(rs.getString("last_name"));
                faculty.setEmail(rs.getString("email"));
                faculty.setPhone(rs.getString("phone"));
                faculty.setDepartmentId(rs.getInt("department_id"));
                faculty.setDepartmentName(rs.getString("department_name"));
                faculty.setDesignation(rs.getString("designation"));
                
                facultyList.add(faculty);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return facultyList;
    }
    
    public Faculty getFacultyById(int facultyId) {
        String query = "SELECT f.*, d.department_name FROM faculty f " +
                       "JOIN departments d ON f.department_id = d.department_id " +
                       "WHERE f.faculty_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, facultyId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Faculty faculty = new Faculty();
                    faculty.setFacultyId(rs.getInt("faculty_id"));
                    faculty.setFirstName(rs.getString("first_name"));
                    faculty.setLastName(rs.getString("last_name"));
                    faculty.setEmail(rs.getString("email"));
                    faculty.setPhone(rs.getString("phone"));
                    faculty.setDepartmentId(rs.getInt("department_id"));
                    faculty.setDepartmentName(rs.getString("department_name"));
                    faculty.setDesignation(rs.getString("designation"));
                    
                    return faculty;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public boolean addFaculty(Faculty faculty) {
        String query = "INSERT INTO faculty (first_name, last_name, email, phone, " +
                       "department_id, designation) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, faculty.getFirstName());
            stmt.setString(2, faculty.getLastName());
            stmt.setString(3, faculty.getEmail());
            stmt.setString(4, faculty.getPhone());
            stmt.setInt(5, faculty.getDepartmentId());
            stmt.setString(6, faculty.getDesignation());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateFaculty(Faculty faculty) {
        String query = "UPDATE faculty SET first_name = ?, last_name = ?, email = ?, " +
                       "phone = ?, department_id = ?, designation = ? WHERE faculty_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, faculty.getFirstName());
            stmt.setString(2, faculty.getLastName());
            stmt.setString(3, faculty.getEmail());
            stmt.setString(4, faculty.getPhone());
            stmt.setInt(5, faculty.getDepartmentId());
            stmt.setString(6, faculty.getDesignation());
            stmt.setInt(7, faculty.getFacultyId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteFaculty(int facultyId) {
        String query = "DELETE FROM faculty WHERE faculty_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, facultyId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}