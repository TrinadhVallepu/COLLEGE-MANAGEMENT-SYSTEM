package com.college.servlet;

import com.college.dao.CourseDAO;
import com.college.model.Course;
import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/courses/*")
public class CourseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CourseDAO courseDAO;
    
    public void init() {
        courseDAO = new CourseDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action == null) {
            action = "/list";
        }
        
        try {
            switch (action) {
                case "/new":
                    showNewForm(request, response);
                    break;
                case "/insert":
                    insertCourse(request, response);
                    break;
                case "/delete":
                    deleteCourse(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateCourse(request, response);
                    break;
                case "/view":
                    viewCourse(request, response);
                    break;
                default:
                    listCourse(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
    
    private void listCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Course> listCourse = courseDAO.getAllCourses();
        request.setAttribute("listCourse", listCourse);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-list.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Course existingCourse = courseDAO.getCourseById(id);
        request.setAttribute("course", existingCourse);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void insertCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String courseName = request.getParameter("courseName");
            String courseCode = request.getParameter("courseCode");
            int credits = Integer.parseInt(request.getParameter("credits"));
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            int facultyId = Integer.parseInt(request.getParameter("facultyId"));
            String description = request.getParameter("description");
            
            Course newCourse = new Course();
            newCourse.setCourseName(courseName);
            newCourse.setCourseCode(courseCode);
            newCourse.setCredits(credits);
            newCourse.setDepartmentId(departmentId);
            newCourse.setFacultyId(facultyId);
            newCourse.setDescription(description);
            
            courseDAO.addCourse(newCourse);
            response.sendRedirect(request.getContextPath() + "/courses/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding course: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void updateCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String courseName = request.getParameter("courseName");
            String courseCode = request.getParameter("courseCode");
            int credits = Integer.parseInt(request.getParameter("credits"));
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            int facultyId = Integer.parseInt(request.getParameter("facultyId"));
            String description = request.getParameter("description");
            
            Course course = new Course();
            course.setCourseId(id);
            course.setCourseName(courseName);
            course.setCourseCode(courseCode);
            course.setCredits(credits);
            course.setDepartmentId(departmentId);
            course.setFacultyId(facultyId);
            course.setDescription(description);
            
            courseDAO.updateCourse(course);
            response.sendRedirect(request.getContextPath() + "/courses/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating course: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void deleteCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        courseDAO.deleteCourse(id);
        response.sendRedirect(request.getContextPath() + "/courses/list");
    }
    
    private void viewCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Course course = courseDAO.getCourseById(id);
        request.setAttribute("course", course);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/course/course-details.jsp");
        dispatcher.forward(request, response);
    }
}