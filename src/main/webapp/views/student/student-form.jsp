<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Student" %>
<%@ page import="com.college.dao.DepartmentDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Form - College Management System</title>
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
            <h1>
                <%
                    Student student = (Student) request.getAttribute("student");
                    if (student != null) {
                        out.print("Edit Student");
                    } else {
                        out.print("Add New Student");
                    }
                %>
            </h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/students/<%= (student != null) ? "update" : "insert" %>" method="post">
                    <% if (student != null) { %>
                        <input type="hidden" name="id" value="<%= student.getStudentId() %>">
                    <% } %>
                    
                    <div class="form-group">
                        <label for="firstName">First Name</label>
                        <input type="text" id="firstName" name="firstName" class="form-control" 
                               value="<%= (student != null) ? student.getFirstName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="lastName">Last Name</label>
                        <input type="text" id="lastName" name="lastName" class="form-control" 
                               value="<%= (student != null) ? student.getLastName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               value="<%= (student != null) ? student.getEmail() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone</label>
                        <input type="text" id="phone" name="phone" class="form-control" 
                               value="<%= (student != null) ? student.getPhone() : "" %>">
                    </div>
                    
                    <div class="form-group">
                        <label for="dateOfBirth">Date of Birth</label>
                        <input type="date" id="dateOfBirth" name="dateOfBirth" class="form-control" 
                               value="<%= (student != null && student.getDateOfBirth() != null) ? 
                                       new java.text.SimpleDateFormat("yyyy-MM-dd").format(student.getDateOfBirth()) : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="address">Address</label>
                        <textarea id="address" name="address" class="form-control" rows="3"><%= (student != null) ? student.getAddress() : "" %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="admissionDate">Admission Date</label>
                        <input type="date" id="admissionDate" name="admissionDate" class="form-control" 
                               value="<%= (student != null && student.getAdmissionDate() != null) ? 
                                       new java.text.SimpleDateFormat("yyyy-MM-dd").format(student.getAdmissionDate()) : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="departmentId">Department</label>
                        <select id="departmentId" name="departmentId" class="form-control" required>
                            <option value="">Select Department</option>
                            <%
                                DepartmentDAO departmentDAO = new DepartmentDAO();
                                List<Department> departments = departmentDAO.getAllDepartments();
                                for (Department dept : departments) {
                            %>
                                <option value="<%= dept.getDepartmentId() %>" 
                                        <%= (student != null && student.getDepartmentId() == dept.getDepartmentId()) ? "selected" : "" %>>
                                    <%= dept.getDepartmentName() %>
                                </option>
                            <%
                                }
                            %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">
                            <%= (student != null) ? "Update" : "Save" %>
                        </button>
                        <a href="${pageContext.request.contextPath}/students/list" class="btn btn-danger">Cancel</a>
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