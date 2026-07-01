

import dao.adoptionDAO;
import dao.surrenderDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.adoption;
import model.adoptionApplication;
import model.surrenderingApplication;

//@WebServlet("/managerAdoptionServlet")
public class managerAdoptionServlet extends HttpServlet {
    private adoptionDAO dao = new adoptionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    try {
        adoptionDAO dao = new adoptionDAO();
        
        // Use the new method that fetches everyone and joins with the user table
        List<adoption> apps = dao.getAllApplications();

        request.setAttribute("adoptionApps", apps);
        request.getRequestDispatcher("managerAdoption.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
    }
}
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}