<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Course" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Courses - College Management System</title>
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
                <li><a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/students/list">Students</a></li>
                <li><a href="${pageContext.request.contextPath}/faculty/list">Faculty</a></li>
                <li><a href="${pageContext.request.contextPath}/courses/list" class="active">Courses</a></li>
                <li><a href="${pageContext.request.contextPath}/departments/list">Departments</a></li>
            </ul>
        </div>

        <div class="main-content">
            <div class="content-header">
                <h1>Courses</h1>
                <a href="${pageContext.request.contextPath}/courses/new" class="btn btn-primary">Add New Course</a>
            </div>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert alert-success">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Course Name</th>
                            <th>Course Code</th>
                            <th>Credits</th>
                            <th>Department</th>
                            <th>Faculty</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Course> listCourse = (List<Course>) request.getAttribute("listCourse");
                            for (Course course : listCourse) {
                        %>
                        <tr>
                            <td><%= course.getCourseId() %></td>
                            <td><%= course.getCourseName() %></td>
                            <td><%= course.getCourseCode() %></td>
                            <td><%= course.getCredits() %></td>
                            <td><%= course.getDepartmentName() %></td>
                            <td><%= course.getFacultyName() %></td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/courses/view?id=<%= course.getCourseId() %>" class="btn btn-sm btn-primary">View</a>
                                <a href="${pageContext.request.contextPath}/courses/edit?id=<%= course.getCourseId() %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="${pageContext.request.contextPath}/courses/delete?id=<%= course.getCourseId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this course?')">Delete</a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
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