import dao.surrenderDAO;
import model.surrenderingApplication;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import util.DBConnection;

//@WebServlet("/surrenderingServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class surrenderingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }
        
        try {
            surrenderDAO dao = new surrenderDAO();
            int userID = (int) session.getAttribute("userID");
            List<surrenderingApplication> apps = dao.getApplicationsByUser(userID);
            request.setAttribute("applications", apps);
            request.getRequestDispatcher("/surrendering.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        int userID = (int) session.getAttribute("userID");
        String action = request.getParameter("action");
        surrenderDAO dao = new surrenderDAO();

        try {
            // 1. HANDLE DELETE
            if ("delete".equals(action)) {
                try {
                    int surrenderID = Integer.parseInt(request.getParameter("surrenderID"));
                    

                    // Call the delete method
                    dao.deleteApplication(surrenderID);

                    // Redirect back to the user application page
                    response.sendRedirect("surrenderingServlet?msg=deleted");
                } catch (Exception e) {
                    e.printStackTrace();
                    response.sendRedirect("surrenderingServlet?error=true");
                }
            }

            // 2. HANDLE UPDATE (EDIT)
            else if ("update".equals(action)) {
                surrenderingApplication app = new surrenderingApplication();
                app.setSurrenderingID(Integer.parseInt(request.getParameter("surrenderingID")));
                app.setCatName(request.getParameter("catName"));
                app.setCatAge(parseSafeInt(request.getParameter("catAge")));
                app.setBreed(request.getParameter("breed"));
                app.setReason(request.getParameter("reason"));
                app.setHealthCondition(request.getParameter("healthCondition"));
                app.setCatBehavior(request.getParameter("catBehavior"));
                app.setVaccineStatus(request.getParameter("vaccineStatus"));
                app.setSpayedNeutered(request.getParameter("spayedNeutered"));
                app.setAddress(request.getParameter("address"));
                app.setPhoneNumber(parseSafeInt(request.getParameter("phoneNumber")));
                app.setEmergencyPhone(parseSafeInt(request.getParameter("emergencyPhone")));

                dao.updateApplication(app);
                request.setAttribute("message", "Application updated successfully!");
                doGet(request, response);
                return;
            }

            // 3. HANDLE NEW SUBMISSION (If no action or "submit")
            else {
                surrenderingApplication app = new surrenderingApplication();
                app.setUserID(userID);
                app.setCatName(request.getParameter("catName"));
                app.setReason(request.getParameter("reason"));
                app.setHealthCondition(request.getParameter("healthCondition"));
                app.setCatBehavior(request.getParameter("catBehavior"));
                app.setVaccineStatus(request.getParameter("vaccineStatus"));
                app.setSpayedNeutered(request.getParameter("spayedNeutered"));
                app.setAddress(request.getParameter("address"));
                app.setBreed(request.getParameter("breed"));
                app.setGender(request.getParameter("gender"));
                app.setCatAge(parseSafeInt(request.getParameter("catAge")));
                app.setPhoneNumber(parseSafeInt(request.getParameter("phoneNumber")));
                app.setEmergencyPhone(parseSafeInt(request.getParameter("emergencyPhone")));

                dao.save(app);
                request.setAttribute("message", "Application submitted successfully!");
                doGet(request, response);
            }

        } catch (Exception e) {
            Logger.getLogger(surrenderingServlet.class.getName()).log(Level.SEVERE, null, e);
            request.setAttribute("message", "Error: " + e.getMessage());
            doGet(request, response);
        }
    }

    // HELPER METHOD (Must be outside doPost)
    private int parseSafeInt(String value) {
        try {
            if (value == null || value.trim().isEmpty()) {
                return 0;
            }
            // Remove non-numeric characters (like spaces or dashes in phone numbers)
            return Integer.parseInt(value.replaceAll("[^0-9]", ""));
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}