package com.college.servlet;

import com.college.dao.DepartmentDAO;
import com.college.model.Department;
import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/departments/*")
public class DepartmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DepartmentDAO departmentDAO;
    
    public void init() {
        departmentDAO = new DepartmentDAO();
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
                    insertDepartment(request, response);
                    break;
                case "/delete":
                    deleteDepartment(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateDepartment(request, response);
                    break;
                case "/view":
                    viewDepartment(request, response);
                    break;
                default:
                    listDepartment(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
    
    private void listDepartment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Department> listDepartment = departmentDAO.getAllDepartments();
        request.setAttribute("listDepartment", listDepartment);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-list.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Department existingDepartment = departmentDAO.getDepartmentById(id);
        request.setAttribute("department", existingDepartment);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void insertDepartment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String departmentName = request.getParameter("departmentName");
            String departmentCode = request.getParameter("departmentCode");
            String description = request.getParameter("description");
            
            Department newDepartment = new Department();
            newDepartment.setDepartmentName(departmentName);
            newDepartment.setDepartmentCode(departmentCode);
            newDepartment.setDescription(description);
            
            departmentDAO.addDepartment(newDepartment);
            response.sendRedirect(request.getContextPath() + "/departments/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding department: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void updateDepartment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String departmentName = request.getParameter("departmentName");
            String departmentCode = request.getParameter("departmentCode");
            String description = request.getParameter("description");
            
            Department department = new Department();
            department.setDepartmentId(id);
            department.setDepartmentName(departmentName);
            department.setDepartmentCode(departmentCode);
            department.setDescription(description);
            
            departmentDAO.updateDepartment(department);
            response.sendRedirect(request.getContextPath() + "/departments/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating department: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void deleteDepartment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        departmentDAO.deleteDepartment(id);
        response.sendRedirect(request.getContextPath() + "/departments/list");
    }
    
    private void viewDepartment(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Department department = departmentDAO.getDepartmentById(id);
        request.setAttribute("department", department);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/department/department-details.jsp");
        dispatcher.forward(request, response);
    }
}