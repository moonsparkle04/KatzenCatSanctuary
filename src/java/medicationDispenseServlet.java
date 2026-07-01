// Adjust this package line based on your project directory structure

import dao.medicationDispenseDAO;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.medicationDispense;
import model.cat;

//@WebServlet("/medicationDispenseServlet")
public class medicationDispenseServlet extends HttpServlet {
    // Reusing this class-level DAO instance across both GET and POST
    private medicationDispenseDAO dao = new medicationDispenseDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Initialize lists as empty so the JSP doesn't hit a NullPointerException if the DB fails
        List<medicationDispense> list = new ArrayList<>();
        List<cat> catList = new ArrayList<>(); 

        try {
            // Wrap the DB calls inside a try block to handle the checked exceptions
            list = dao.getAllMedications();
            catList = dao.getActiveCats(); 
        } catch (Exception e) {
            System.out.println("[ERROR] General error loading medication page context");
            e.printStackTrace();
        }

    // Pass the lists down to the view layer
    request.setAttribute("medList", list);
    request.setAttribute("inTreatmentCats", catList); 

    request.getRequestDispatcher("medicationDispense.jsp").forward(request, response);
}
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
         
        try {
            String action = request.getParameter("action");
            
            if ("create".equals(action)) {
                int catID = Integer.parseInt(request.getParameter("catID"));
                String medicationName = request.getParameter("medicationName");
                String dosage = request.getParameter("dosage");
                String dispenseTime = request.getParameter("dispenseTime");
                String medicationNotes = request.getParameter("medicationNotes");
                
                dao.createMedications(catID, medicationName, dosage, dispenseTime, medicationNotes);
            }
            else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("dispenseId"));
                dao.deleteMedication(id);
            }
            else if ("update".equals(action)) {
                int dispenseID = Integer.parseInt(request.getParameter("dispenseID"));
                int catID = Integer.parseInt(request.getParameter("catID"));
                String medName = request.getParameter("medicationName");
                String dosage = request.getParameter("dosage");
                String dispenseTime = request.getParameter("dispenseTime");
                String notes = request.getParameter("medicationNotes");
                
                // FIXED: Executes the persistent update call on your DAO
                dao.updateMedication(dispenseID, catID, medName, dosage, dispenseTime, notes);
            } 
            else {
                // Fallback action for when the "Mark as Dispensed" button is clicked
                int id = Integer.parseInt(request.getParameter("id"));
                dao.updateStatus(id);
            }
        } 
        catch (Exception e) {
            e.printStackTrace();
        }
        
        // Route back through the servlet pipeline safely
        response.sendRedirect(request.getContextPath() +"/medicationDispenseServlet");
    }

    private static class SQLException {

        public SQLException() {
        }
    }
}