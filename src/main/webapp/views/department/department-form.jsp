<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Department Form - College Management System</title>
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
            <h1>
                <%
                    Department department = (Department) request.getAttribute("department");
                    if (department != null) {
                        out.print("Edit Department");
                    } else {
                        out.print("Add New Department");
                    }
                %>
            </h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/departments/<%= (department != null) ? "update" : "insert" %>" method="post">
                    <% if (department != null) { %>
                        <input type="hidden" name="id" value="<%= department.getDepartmentId() %>">
                    <% } %>
                    
                    <div class="form-group">
                        <label for="departmentName">Department Name</label>
                        <input type="text" id="departmentName" name="departmentName" class="form-control" 
                               value="<%= (department != null) ? department.getDepartmentName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="departmentCode">Department Code</label>
                        <input type="text" id="departmentCode" name="departmentCode" class="form-control" 
                               value="<%= (department != null) ? department.getDepartmentCode() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="description">Description</label>
                        <textarea id="description" name="description" class="form-control" rows="4"><%= (department != null) ? department.getDescription() : "" %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">
                            <%= (department != null) ? "Update" : "Save" %>
                        </button>
                        <a href="${pageContext.request.contextPath}/departments/list" class="btn btn-danger">Cancel</a>
                    </div>
                </form>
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