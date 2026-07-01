/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import dao.volunteerDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.volunteerApplication;
import util.DBConnection;
/**
 *
 * @author user-pc
 */
//@WebServlet("/managerVolunteerServlet")
public class managerVolunteerServlet extends HttpServlet {
    private volunteerDAO dao = new volunteerDAO();

    // 1. Load data for Dashboard layout
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            
            List<volunteerApplication> apps = dao.getAllApplications();
            request.setAttribute("volunteerApps", apps);
            request.getRequestDispatcher("managerVolunteer.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("managerOverview?error=true");
        }
    }

    // 2. Intercept Apporove/Reject Actions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int volunteerID = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status"); // APPROVED or REJECTED

            dao.updateStatus(volunteerID, status);
            
            // Reload current panel cleanly
            response.sendRedirect(request.getContextPath() +"/managerVolunteerServlet");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("managerVolunteer?error=true");
        }
    }
}