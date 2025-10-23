<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Students - College Management System</title>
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
                <li><a href="${pageContext.request.contextPath}/students/list" class="active">Students</a></li>
                <li><a href="${pageContext.request.contextPath}/faculty/list">Faculty</a></li>
                <li><a href="${pageContext.request.contextPath}/courses/list">Courses</a></li>
                <li><a href="${pageContext.request.contextPath}/departments/list">Departments</a></li>
            </ul>
        </div>

        <div class="main-content">
            <div class="content-header">
                <h1>Students</h1>
                <a href="${pageContext.request.contextPath}/students/new" class="btn btn-primary">Add New Student</a>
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
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Department</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Student> listStudent = (List<Student>) request.getAttribute("listStudent");
                            for (Student student : listStudent) {
                        %>
                        <tr>
                            <td><%= student.getStudentId() %></td>
                            <td><%= student.getFirstName() + " " + student.getLastName() %></td>
                            <td><%= student.getEmail() %></td>
                            <td><%= student.getPhone() %></td>
                            <td><%= student.getDepartmentName() %></td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/students/view?id=<%= student.getStudentId() %>" class="btn btn-sm btn-primary">View</a>
                                <a href="${pageContext.request.contextPath}/students/edit?id=<%= student.getStudentId() %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="${pageContext.request.contextPath}/students/delete?id=<%= student.getStudentId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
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