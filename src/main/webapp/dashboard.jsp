<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.dao.StudentDAO, com.college.dao.FacultyDAO, com.college.dao.CourseDAO, com.college.dao.DepartmentDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - College Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <header>
        <div class="container">
            <div class="logo">College Management System</div>
            <nav>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a></li>
                    <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="sidebar">
            <ul>
                <li><a href="${pageContext.request.contextPath}/dashboard.jsp" class="active">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/students/list">Students</a></li>
                <li><a href="${pageContext.request.contextPath}/faculty/list">Faculty</a></li>
                <li><a href="${pageContext.request.contextPath}/courses/list">Courses</a></li>
                <li><a href="${pageContext.request.contextPath}/departments/list">Departments</a></li>
            </ul>
        </div>

        <div class="main-content">
            <h1>Dashboard</h1>
            
            <%
                StudentDAO studentDAO = new StudentDAO();
                FacultyDAO facultyDAO = new FacultyDAO();
                CourseDAO courseDAO = new CourseDAO();
                DepartmentDAO departmentDAO = new DepartmentDAO();
                
                int studentCount = studentDAO.getAllStudents().size();
                int facultyCount = facultyDAO.getAllFaculty().size();
                int courseCount = courseDAO.getAllCourses().size();
                int departmentCount = departmentDAO.getAllDepartments().size();
            %>
            
            <div class="dashboard">
                <div class="dashboard-card">
                    <h3>Students</h3>
                    <div class="count"><%= studentCount %></div>
                    <a href="${pageContext.request.contextPath}/students/list" class="btn btn-primary">View All</a>
                </div>
                <div class="dashboard-card">
                    <h3>Faculty</h3>
                    <div class="count"><%= facultyCount %></div>
                    <a href="${pageContext.request.contextPath}/faculty/list" class="btn btn-primary">View All</a>
                </div>
                <div class="dashboard-card">
                    <h3>Courses</h3>
                    <div class="count"><%= courseCount %></div>
                    <a href="${pageContext.request.contextPath}/courses/list" class="btn btn-primary">View All</a>
                </div>
                <div class="dashboard-card">
                    <h3>Departments</h3>
                    <div class="count"><%= departmentCount %></div>
                    <a href="${pageContext.request.contextPath}/departments/list" class="btn btn-primary">View All</a>
                </div>
            </div>

            <div class="table-container">
                <h2>Recent Activities</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Activity</th>
                            <th>User</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>2023-05-15</td>
                            <td>New student registration</td>
                            <td>Admin</td>
                        </tr>
                        <tr>
                            <td>2023-05-14</td>
                            <td>Course added</td>
                            <td>John Smith</td>
                        </tr>
                        <tr>
                            <td>2023-05-13</td>
                            <td>Faculty profile updated</td>
                            <td>Sarah Johnson</td>
                        </tr>
                        <tr>
                            <td>2023-05-12</td>
                            <td>New department created</td>
                            <td>Admin</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <footer>
        <div class="container">
            <p>&copy; 2023 College Management System. All rights reserved.</p>
        </div>
    </footer>
</body>
</html>