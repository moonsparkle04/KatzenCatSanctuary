/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import dao.adoptionDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author user-pc
 */
//@WebServlet("/managerAdoptionActionServlet")
public class managerAdoptionActionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("adoptionID"));
        String status = request.getParameter("action"); // APPROVED or REJECTED
        
        try {
            new adoptionDAO().updateStatus(id, status);
            response.sendRedirect(request.getContextPath() +"/managerAdoptionServlet");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}