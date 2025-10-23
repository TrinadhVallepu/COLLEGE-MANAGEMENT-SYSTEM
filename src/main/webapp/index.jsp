<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>College Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <header>
        <div class="container">
            <div class="logo">College Management System</div>
            <nav>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main>
        <div class="container">
            <div class="dashboard">
                <div class="dashboard-card">
                    <h3>Students</h3>
                    <div class="count">1,250</div>
                </div>
                <div class="dashboard-card">
                    <h3>Faculty</h3>
                    <div class="count">85</div>
                </div>
                <div class="dashboard-card">
                    <h3>Courses</h3>
                    <div class="count">42</div>
                </div>
                <div class="dashboard-card">
                    <h3>Departments</h3>
                    <div class="count">8</div>
                </div>
            </div>

            <div class="welcome-section">
                <h1>Welcome to College Management System</h1>
                <p>A comprehensive solution for managing students, faculty, courses, and departments.</p>
                <div class="cta-buttons">
                    <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary">Login</a>
                    <a href="${pageContext.request.contextPath}/about.jsp" class="btn btn-success">Learn More</a>
                </div>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2023 College Management System. All rights reserved.</p>
        </div>
    </footer>
</body>
</html>