package com.college.servlet;

import com.college.dao.FacultyDAO;
import com.college.model.Faculty;
import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/faculty/*")
public class FacultyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FacultyDAO facultyDAO;
    
    public void init() {
        facultyDAO = new FacultyDAO();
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
                    insertFaculty(request, response);
                    break;
                case "/delete":
                    deleteFaculty(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateFaculty(request, response);
                    break;
                case "/view":
                    viewFaculty(request, response);
                    break;
                default:
                    listFaculty(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
    
    private void listFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Faculty> listFaculty = facultyDAO.getAllFaculty();
        request.setAttribute("listFaculty", listFaculty);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-list.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Faculty existingFaculty = facultyDAO.getFacultyById(id);
        request.setAttribute("faculty", existingFaculty);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void insertFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            String designation = request.getParameter("designation");
            
            Faculty newFaculty = new Faculty();
            newFaculty.setFirstName(firstName);
            newFaculty.setLastName(lastName);
            newFaculty.setEmail(email);
            newFaculty.setPhone(phone);
            newFaculty.setDepartmentId(departmentId);
            newFaculty.setDesignation(designation);
            
            facultyDAO.addFaculty(newFaculty);
            response.sendRedirect(request.getContextPath() + "/faculty/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding faculty: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void updateFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            String designation = request.getParameter("designation");
            
            Faculty faculty = new Faculty();
            faculty.setFacultyId(id);
            faculty.setFirstName(firstName);
            faculty.setLastName(lastName);
            faculty.setEmail(email);
            faculty.setPhone(phone);
            faculty.setDepartmentId(departmentId);
            faculty.setDesignation(designation);
            
            facultyDAO.updateFaculty(faculty);
            response.sendRedirect(request.getContextPath() + "/faculty/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating faculty: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void deleteFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        facultyDAO.deleteFaculty(id);
        response.sendRedirect(request.getContextPath() + "/faculty/list");
    }
    
    private void viewFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Faculty faculty = facultyDAO.getFacultyById(id);
        request.setAttribute("faculty", faculty);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/faculty/faculty-details.jsp");
        dispatcher.forward(request, response);
    }
}