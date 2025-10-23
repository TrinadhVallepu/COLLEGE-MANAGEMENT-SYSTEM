<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Faculty" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Details - College Management System</title>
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
                <li><a href="${pageContext.request.contextPath}/faculty/list" class="active">Faculty</a></li>
                <li><a href="${pageContext.request.contextPath}/courses/list">Courses</a></li>
                <li><a href="${pageContext.request.contextPath}/departments/list">Departments</a></li>
            </ul>
        </div>

        <div class="main-content">
            <h1>Faculty Details</h1>
            
            <%
                Faculty faculty = (Faculty) request.getAttribute("faculty");
            %>
            
            <div class="form-container">
                <div class="faculty-details">
                    <div class="detail-row">
                        <div class="detail-label">Faculty ID:</div>
                        <div class="detail-value"><%= faculty.getFacultyId() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Name:</div>
                        <div class="detail-value"><%= faculty.getFirstName() + " " + faculty.getLastName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Email:</div>
                        <div class="detail-value"><%= faculty.getEmail() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Phone:</div>
                        <div class="detail-value"><%= faculty.getPhone() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Department:</div>
                        <div class="detail-value"><%= faculty.getDepartmentName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Designation:</div>
                        <div class="detail-value"><%= faculty.getDesignation() %></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <a href="${pageContext.request.contextPath}/faculty/edit?id=<%= faculty.getFacultyId() %>" class="btn btn-warning">Edit</a>
                    <a href="${pageContext.request.contextPath}/faculty/list" class="btn btn-primary">Back to List</a>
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
        .faculty-details {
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