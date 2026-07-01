/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import dao.adoptionDAO;
import dao.catDAO;
import dao.surrenderDAO;
import model.surrenderingApplication;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.*;
import javax.servlet.http.HttpSession;
import model.adoption;
import model.adoptionApplication;

import model.surrenderingApplication;
/**
 *
 * @author user-pc
 */
//@WebServlet("/managerOverview")
public class managerOverview extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔐 Security check
        if (session == null || !"Sanctuary Manager".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "overview";

        try {
            // ✅ Move DAOs here (shared across all cases)
            surrenderDAO sDao = new surrenderDAO();
            adoptionDAO aDao = new adoptionDAO();
            catDAO cDao = new catDAO();

            switch (action) {

                case "surrender":
                    List<surrenderingApplication> surrenderApps =
                            sDao.getPendingApplications();
                    request.setAttribute("applications", surrenderApps);
                    request.getRequestDispatcher("managerSurrender.jsp")
                           .forward(request, response);
                    break;

                case "adoption":
                    List<adoption> adoptionApps =
                            aDao.getAllApplications();
                    request.setAttribute("applications", adoptionApps);
                    request.getRequestDispatcher("managerAdoption.jsp")
                           .forward(request, response);
                    break;


                case "overview":
                default:
                    int pendingSurrenders = sDao.countByStatus("PENDING");
                    int pendingAdoptions = aDao.countByStatus("PENDING");
                    int currentCats = cDao.getTotalCatCount();
                    int maxCapacity = 80;

                    System.out.println("DEBUG: Surrenders: " + pendingSurrenders +
                                       " | Adoptions: " + pendingAdoptions +
                                       " | Cats: " + currentCats);

                    request.setAttribute("pendingSurrenderCount", pendingSurrenders);
                    request.setAttribute("pendingAdoptionCount", pendingAdoptions);
                    request.setAttribute("currentCatCount", currentCats);
                    request.setAttribute("maxCapacity", maxCapacity);

                    request.getRequestDispatcher("managerOverview.jsp")
                           .forward(request, response);
                    break;
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}