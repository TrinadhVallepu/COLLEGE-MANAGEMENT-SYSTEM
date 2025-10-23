<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Department Details - College Management System</title>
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
            <h1>Department Details</h1>
            
            <%
                Department department = (Department) request.getAttribute("department");
            %>
            
            <div class="form-container">
                <div class="department-details">
                    <div class="detail-row">
                        <div class="detail-label">Department ID:</div>
                        <div class="detail-value"><%= department.getDepartmentId() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Department Name:</div>
                        <div class="detail-value"><%= department.getDepartmentName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Department Code:</div>
                        <div class="detail-value"><%= department.getDepartmentCode() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Description:</div>
                        <div class="detail-value"><%= department.getDescription() %></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <a href="${pageContext.request.contextPath}/departments/edit?id=<%= department.getDepartmentId() %>" class="btn btn-warning">Edit</a>
                    <a href="${pageContext.request.contextPath}/departments/list" class="btn btn-primary">Back to List</a>
                </div>
            </div>
        </div>
    </div>

    <footer>
        <div class="container">
            <p>&copy; 2023 College Management System. All rights reserved.</p>
        </div>
    </footer>
    
    <style>
        .department-details {
            margin-bottom: 30px;
        }
        
        .detail-row {
            display: flex;
            margin-bottom: 15px;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
        }
        
        .detail-label {
            font-weight: bold;
            width: 150px;
            color: #2c3e50;
        }
        
        .detail-value {
            flex: 1;
        }
    </style>
</body>
</html>