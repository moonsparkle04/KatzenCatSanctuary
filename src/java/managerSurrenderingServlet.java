


import dao.surrenderDAO;
import model.surrenderingApplication;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import util.DBConnection;

//@WebServlet("/managerSurrenderingServlet")
public class managerSurrenderingServlet extends HttpServlet {

    @Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    try {
        surrenderDAO dao = new surrenderDAO();
        
        // Use the new method that fetches everyone and joins with the user table
        List<surrenderingApplication> apps = dao.getAllApplicationsForManager();

        request.setAttribute("applications", apps);
        request.getRequestDispatcher("managerSurrender.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
    }
}
}