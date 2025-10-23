<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Student" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Details - College Management System</title>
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
            <h1>Student Details</h1>
            
            <%
                Student student = (Student) request.getAttribute("student");
                SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
            %>
            
            <div class="form-container">
                <div class="student-details">
                    <div class="detail-row">
                        <div class="detail-label">Student ID:</div>
                        <div class="detail-value"><%= student.getStudentId() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Name:</div>
                        <div class="detail-value"><%= student.getFirstName() + " " + student.getLastName() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Email:</div>
                        <div class="detail-value"><%= student.getEmail() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Phone:</div>
                        <div class="detail-value"><%= student.getPhone() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Date of Birth:</div>
                        <div class="detail-value"><%= (student.getDateOfBirth() != null) ? dateFormat.format(student.getDateOfBirth()) : "" %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Address:</div>
                        <div class="detail-value"><%= student.getAddress() %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Admission Date:</div>
                        <div class="detail-value"><%= (student.getAdmissionDate() != null) ? dateFormat.format(student.getAdmissionDate()) : "" %></div>
                    </div>
                    
                    <div class="detail-row">
                        <div class="detail-label">Department:</div>
                        <div class="detail-value"><%= student.getDepartmentName() %></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <a href="${pageContext.request.contextPath}/students/edit?id=<%= student.getStudentId() %>" class="btn btn-warning">Edit</a>
                    <a href="${pageContext.request.contextPath}/students/list" class="btn btn-primary">Back to List</a>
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
        .student-details {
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