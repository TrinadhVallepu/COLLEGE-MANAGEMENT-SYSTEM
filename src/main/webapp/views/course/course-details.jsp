<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Course" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Details - College Management System</title>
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
            <h1>Course Details</h1>
            
            <%
                Course course = (Course) request.getAttribute("course");
            %>
            
            <div class="form-container">
                <div class="course-details">
                    <div class="detail-row">
                        <div class="detail-label">Course ID:</div>
                        <div class="detail-value"><%= course.getCourseId() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Course Name:</div>
                        <div class="detail-value"><%= course.getCourseName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Course Code:</div>
                        <div class="detail-value"><%= course.getCourseCode() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Credits:</div>
                        <div class="detail-value"><%= course.getCredits() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Department:</div>
                        <div class="detail-value"><%= course.getDepartmentName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Faculty:</div>
                        <div class="detail-value"><%= course.getFacultyName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Description:</div>
                        <div class="detail-value"><%= course.getDescription() %></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <a href="${pageContext.request.contextPath}/courses/edit?id=<%= course.getCourseId() %>" class="btn btn-warning">Edit</a>
                    <a href="${pageContext.request.contextPath}/courses/list" class="btn btn-primary">Back to List</a>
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
        .course-details {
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