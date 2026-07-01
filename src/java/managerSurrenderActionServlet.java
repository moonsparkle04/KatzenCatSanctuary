/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import dao.surrenderDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

//@WebServlet("/managerSurrenderActionServlet")
public class managerSurrenderActionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Security Check
        HttpSession session = request.getSession(false);
        if (session == null || !"Sanctuary Manager".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        String action = request.getParameter("action"); // "APPROVED" or "REJECTED"

        if (idStr != null && action != null) {
            try {
                int applicationId = Integer.parseInt(idStr);
                surrenderDAO dao = new surrenderDAO();
                
                // You will need to create this method in your surrenderDAO
                boolean success = dao.updateApplicationStatus(applicationId, action);

                if (success) {
                    // Redirect back to the list with a success message
                    response.sendRedirect("managerSurrenderingServlet?msg=updated");
                } else {
                    response.sendRedirect("managerSurrenderingServlet?msg=error");
                }
            } catch (Exception e) {
                throw new ServletException(e);
            }
        }
    }
}