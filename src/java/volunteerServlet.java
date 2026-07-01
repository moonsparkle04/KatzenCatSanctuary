 // Adjust this matching your project package structure

import dao.volunteerDAO;
import model.volunteerApplication;
import java.io.IOException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

//@WebServlet("/volunteerServlet")
public class volunteerServlet extends HttpServlet {
    private volunteerDAO dao = new volunteerDAO();
    private static final Logger LOGGER = Logger.getLogger(volunteerServlet.class.getName());

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        try {
            int userID = Integer.parseInt(session.getAttribute("userID").toString());

            // GET method strictly retrieves recent records for view rendering
            List<volunteerApplication> myVolunteerApps = dao.getApplicationsByUserId(userID);
            request.setAttribute("myVolunteerApps", myVolunteerApps);

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error processing GET dashboard records", e);
        }

        request.getRequestDispatcher("volunteerUser.jsp").forward(request, response);
    }

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("userID") == null) {
        response.sendRedirect(request.getContextPath() +"/login.jsp");
        return;
    }

    int userID = Integer.parseInt(session.getAttribute("userID").toString());
    String action = request.getParameter("action");

    try {
        // === ACTION 1: DELETION HANDLING ===
        if ("delete".equals(action)) {
            int volunteerID = Integer.parseInt(request.getParameter("id"));
            dao.deleteApplication(volunteerID);
            response.sendRedirect("volunteerServlet?success=true&msg=deleted");
            return;
        }

        // Extract and format fields to match database types (varchar / text)
        String startVal = request.getParameter("availabilityStart");
        String endVal = request.getParameter("availabilityEnd");
        String availability = (endVal != null && !endVal.trim().isEmpty()) ? startVal + " to " + endVal.trim() : startVal;

        String[] rawTasks = request.getParameterValues("tasks");
        String tasks = (rawTasks != null) ? String.join(", ", rawTasks) : "None Selected";

        String experience = request.getParameter("experience");
        String skills = request.getParameter("skills");
        String motivation = request.getParameter("motivation");

        // Map fields to model instance
        volunteerApplication app = new volunteerApplication();
        app.setUserID(userID);                 // column 2 (int)
        app.setAvailability(availability);     // column 3 (varchar)
        app.setTasks(tasks);                   // column 4 (varchar)
        app.setExperience((experience == null || experience.trim().isEmpty()) ? "None stated" : experience); // column 5 (text)
        app.setSkills((skills == null || skills.trim().isEmpty()) ? "None stated" : skills);                 // column 6 (text)
        app.setMotivation(motivation);         // column 7 (text)

        // === ACTION 2: UPDATE OPERATION ===
        if ("update".equals(action)) {
            int volunteerID = Integer.parseInt(request.getParameter("volunteerID")); // column 1 (int)
            app.setVolunteerID(volunteerID);
            
            // Retain status, or reset to PENDING for admin review upon modification
            String currentStatus = request.getParameter("status");
            app.setStatus((currentStatus != null && !currentStatus.isEmpty()) ? currentStatus : "PENDING"); // column 8 (varchar)
            
            boolean isUpdated = dao.updateApplication(app);
            if (isUpdated) {
                response.sendRedirect("volunteerServlet?success=true&msg=updated");
            } else {
                response.sendRedirect("volunteerServlet?error=failedToUpdate");
            }
            return;
        } 
        
        // === ACTION 3: INSERT NEW APPLICATION ===
        else {
            app.setStatus("PENDING"); // New entries always start as PENDING
            dao.insertApplication(app);
            response.sendRedirect("volunteerServlet?success=true&msg=inserted");
            return;
        }

    } catch (Exception e) {
        Logger.getLogger(volunteerServlet.class.getName()).log(Level.SEVERE, "Error in POST execution schema mapping", e);
        response.sendRedirect("volunteerServlet?error=systemError");
    }
}
}