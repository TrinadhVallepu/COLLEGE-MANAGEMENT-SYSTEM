package com.college.servlet;

import com.college.dao.StudentDAO;
import com.college.model.Student;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/students/*")
public class StudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO;
    
    public void init() {
        studentDAO = new StudentDAO();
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
                    insertStudent(request, response);
                    break;
                case "/delete":
                    deleteStudent(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateStudent(request, response);
                    break;
                case "/view":
                    viewStudent(request, response);
                    break;
                default:
                    listStudent(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
    
    private void listStudent(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Student> listStudent = studentDAO.getAllStudents();
        request.setAttribute("listStudent", listStudent);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-list.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Student existingStudent = studentDAO.getStudentById(id);
        request.setAttribute("student", existingStudent);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-form.jsp");
        dispatcher.forward(request, response);
    }
    
    private void insertStudent(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dateOfBirth = sdf.parse(request.getParameter("dateOfBirth"));
            Date admissionDate = sdf.parse(request.getParameter("admissionDate"));
            
            String address = request.getParameter("address");
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            
            Student newStudent = new Student();
            newStudent.setFirstName(firstName);
            newStudent.setLastName(lastName);
            newStudent.setEmail(email);
            newStudent.setPhone(phone);
            newStudent.setDateOfBirth(dateOfBirth);
            newStudent.setAddress(address);
            newStudent.setAdmissionDate(admissionDate);
            newStudent.setDepartmentId(departmentId);
            
            studentDAO.addStudent(newStudent);
            response.sendRedirect(request.getContextPath() + "/students/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error adding student: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void updateStudent(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dateOfBirth = sdf.parse(request.getParameter("dateOfBirth"));
            Date admissionDate = sdf.parse(request.getParameter("admissionDate"));
            
            String address = request.getParameter("address");
            int departmentId = Integer.parseInt(request.getParameter("departmentId"));
            
            Student student = new Student();
            student.setStudentId(id);
            student.setFirstName(firstName);
            student.setLastName(lastName);
            student.setEmail(email);
            student.setPhone(phone);
            student.setDateOfBirth(dateOfBirth);
            student.setAddress(address);
            student.setAdmissionDate(admissionDate);
            student.setDepartmentId(departmentId);
            
            studentDAO.updateStudent(student);
            response.sendRedirect(request.getContextPath() + "/students/list");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating student: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-form.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    private void deleteStudent(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        studentDAO.deleteStudent(id);
        response.sendRedirect(request.getContextPath() + "/students/list");
    }
    
    private void viewStudent(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Student student = studentDAO.getStudentById(id);
        request.setAttribute("student", student);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/student/student-details.jsp");
        dispatcher.forward(request, response);
    }
}