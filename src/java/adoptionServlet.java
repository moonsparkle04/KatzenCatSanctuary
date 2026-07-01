/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import dao.adoptionDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import java.sql.DriverManager;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.http.HttpSession;
import model.*;
import util.DBConnection;

/**
 *
 * @author user-pc
 */


//@WebServlet("/adoptionServlet")
    public class adoptionServlet extends HttpServlet {
    private adoptionDAO dao = new adoptionDAO();

        /*private static final String DB_URL = "jdbc:mysql://localhost:3307/katzen";
        private static final String DB_USER = "root";
        private static final String DB_PASS = "root";
        */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("userID") == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            int userID = (int) session.getAttribute("userID");

            // ✅ 1. Get eligible cats
            List<cat> eligibleCats = dao.getEligibleCats();

            // ✅ 2. Get user's adoption applications
            List<adoption> myApps = dao.getApplicationsByUserId(userID);

            // ✅ Send to JSP
            request.setAttribute("eligibleCats", eligibleCats);
            request.setAttribute("myApps", myApps);

            request.getRequestDispatcher("adoptionUser.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userID = (int) session.getAttribute("userID");
        String action = request.getParameter("action");
        boolean success = false;

        try {
            // Changed condition to accept either "create" (from adoptionUser.jsp) or "add"
            if ("create".equals(action) || "add".equals(action)) {
                adoption app = new adoption();
                app.setUserID(userID);
                app.setCatID(Integer.parseInt(request.getParameter("catID")));

                // Populate all form parameters automatically using your helper method
                populateApp(app, request);

                // Call the insert method to save to the database
                success = dao.insertApplication(app);

            } else if ("update".equals(action)) {
                adoption app = new adoption();
                app.setAdoptionID(Integer.parseInt(request.getParameter("adoptionID")));
                populateApp(app, request);
                success = dao.updateApplication(app);

            } else if ("delete".equals(action)) {
                int adoptionID = Integer.parseInt(request.getParameter("adoptionID"));
                success = dao.deleteApplication(adoptionID);
            }

            // Redirect with query response string back to user view
            if (success) {
                response.sendRedirect("adoptionServlet?success=true");
            } else {
                response.sendRedirect("adoptionServlet?error=true");
            }
        } catch (Exception ex) {
            java.util.logging.Logger.getLogger(adoptionServlet.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
            response.sendRedirect("adoptionServlet?error=true");
        }
    }

    // Helper method to reduce code duplication
    private void populateApp(adoption app, HttpServletRequest request) {
        app.setLivingSpace(request.getParameter("livingSpace"));
        app.setAdoptionReason(request.getParameter("adoptionReason"));
        //app.setAddress(request.getParameter("address"));
        app.setHouseholdComposition(request.getParameter("householdComposition"));
        app.setOtherPets(request.getParameter("otherPets"));
        app.setPreviousPets(request.getParameter("previousPets"));
        app.setExperience(request.getParameter("experience"));
    }
    
}