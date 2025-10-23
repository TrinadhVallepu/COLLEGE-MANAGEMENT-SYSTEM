<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Departments - College Management System</title>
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
                <li><a href="${pageContext.request.contextPath}/courses/list">Courses</a></li>
                <li><a href="${pageContext.request.contextPath}/departments/list" class="active">Departments</a></li>
            </ul>
        </div>

        <div class="main-content">
            <div class="content-header">
                <h1>Departments</h1>
                <a href="${pageContext.request.contextPath}/departments/new" class="btn btn-primary">Add New Department</a>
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
                            <th>Department Name</th>
                            <th>Department Code</th>
                            <th>Description</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Department> listDepartment = (List<Department>) request.getAttribute("listDepartment");
                            for (Department department : listDepartment) {
                        %>
                        <tr>
                            <td><%= department.getDepartmentId() %></td>
                            <td><%= department.getDepartmentName() %></td>
                            <td><%= department.getDepartmentCode() %></td>
                            <td><%= department.getDescription() %></td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/departments/view?id=<%= department.getDepartmentId() %>" class="btn btn-sm btn-primary">View</a>
                                <a href="${pageContext.request.contextPath}/departments/edit?id=<%= department.getDepartmentId() %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="${pageContext.request.contextPath}/departments/delete?id=<%= department.getDepartmentId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this department?')">Delete</a>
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