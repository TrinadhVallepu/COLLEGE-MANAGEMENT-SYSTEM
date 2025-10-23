<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.college.model.Course" %>
<%@ page import="com.college.dao.DepartmentDAO" %>
<%@ page import="com.college.dao.FacultyDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.Department" %>
<%@ page import="com.college.model.Faculty" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Form - College Management System</title>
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
            <h1>
                <%
                    Course course = (Course) request.getAttribute("course");
                    if (course != null) {
                        out.print("Edit Course");
                    } else {
                        out.print("Add New Course");
                    }
                %>
            </h1>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/courses/<%= (course != null) ? "update" : "insert" %>" method="post">
                    <% if (course != null) { %>
                        <input type="hidden" name="id" value="<%= course.getCourseId() %>">
                    <% } %>
                    
                    <div class="form-group">
                        <label for="courseName">Course Name</label>
                        <input type="text" id="courseName" name="courseName" class="form-control" 
                               value="<%= (course != null) ? course.getCourseName() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="courseCode">Course Code</label>
                        <input type="text" id="courseCode" name="courseCode" class="form-control" 
                               value="<%= (course != null) ? course.getCourseCode() : "" %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="credits">Credits</label>
                        <input type="number" id="credits" name="credits" class="form-control" 
                               value="<%= (course != null) ? course.getCredits() : "" %>" min="1" max="10" required>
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
                                        <%= (course != null && course.getDepartmentId() == dept.getDepartmentId()) ? "selected" : "" %>>
                                    <%= dept.getDepartmentName() %>
                                </option>
                            <%
                                }
                            %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="facultyId">Faculty</label>
                        <select id="facultyId" name="facultyId" class="form-control" required>
                            <option value="">Select Faculty</option>
                            <%
                                FacultyDAO facultyDAO = new FacultyDAO();
                                List<Faculty> facultyList = facultyDAO.getAllFaculty();
                                for (Faculty faculty : facultyList) {
                            %>
                                <option value="<%= faculty.getFacultyId() %>" 
                                        <%= (course != null && course.getFacultyId() == faculty.getFacultyId()) ? "selected" : "" %>>
                                    <%= faculty.getFirstName() + " " + faculty.getLastName() %>
                                </option>
                            <%
                                }
                            %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="description">Description</label>
                        <textarea id="description" name="description" class="form-control" rows="4"><%= (course != null) ? course.getDescription() : "" %></textarea>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">
                            <%= (course != null) ? "Update" : "Save" %>
                        </button>
                        <a href="${pageContext.request.contextPath}/courses/list" class="btn btn-danger">Cancel</a>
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