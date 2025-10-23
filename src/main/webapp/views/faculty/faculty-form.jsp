<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Faculty" %>
<%@ page import="com.college.dao.DepartmentDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Form - College Management System</title>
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
            <h1>
                <%
                    Faculty faculty = (Faculty) request.getAttribute("faculty");
                    if (faculty != null) {
                        out.print("Edit Faculty");
                    } else {
                        out.print("Add New Faculty");
                    }
                %>
            </h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/faculty/<%= (faculty != null) ? "update" : "insert" %>" method="post">
                    <% if (faculty != null) { %>
                        <input type="hidden" name="id" value="<%= faculty.getFacultyId() %>">
                    <% } %>
                    
                    <div class="form-group">
                        <label for="firstName">First Name</label>
                        <input type="text" id="firstName" name="firstName" class="form-control" 
                               value="<%= (faculty != null) ? faculty.getFirstName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="lastName">Last Name</label>
                        <input type="text" id="lastName" name="lastName" class="form-control" 
                               value="<%= (faculty != null) ? faculty.getLastName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               value="<%= (faculty != null) ? faculty.getEmail() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone</label>
                        <input type="text" id="phone" name="phone" class="form-control" 
                               value="<%= (faculty != null) ? faculty.getPhone() : "" %>">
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
                                        <%= (faculty != null && faculty.getDepartmentId() == dept.getDepartmentId()) ? "selected" : "" %>>
                                    <%= dept.getDepartmentName() %>
                                </option>
                            <%
                                }
                            %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="designation">Designation</label>
                        <select id="designation" name="designation" class="form-control" required>
                            <option value="">Select Designation</option>
                            <option value="Professor" <%= (faculty != null && "Professor".equals(faculty.getDesignation())) ? "selected" : "" %>>Professor</option>
                            <option value="Associate Professor" <%= (faculty != null && "Associate Professor".equals(faculty.getDesignation())) ? "selected" : "" %>>Associate Professor</option>
                            <option value="Assistant Professor" <%= (faculty != null && "Assistant Professor".equals(faculty.getDesignation())) ? "selected" : "" %>>Assistant Professor</option>
                            <option value="Lecturer" <%= (faculty != null && "Lecturer".equals(faculty.getDesignation())) ? "selected" : "" %>>Lecturer</option>
                            <option value="Lab Assistant" <%= (faculty != null && "Lab Assistant".equals(faculty.getDesignation())) ? "selected" : "" %>>Lab Assistant</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">
                            <%= (faculty != null) ? "Update" : "Save" %>
                        </button>
                        <a href="${pageContext.request.contextPath}/faculty/list" class="btn btn-danger">Cancel</a>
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