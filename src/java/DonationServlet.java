

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.DBConnection;
import dao.DonationDAO;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Donation;

//@WebServlet(name = "DonationServlet", urlPatterns = {"/donationServlet"})
public class DonationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DonationDAO donationDAO;

    @Override
    public void init() throws ServletException {
        donationDAO = new DonationDAO();
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Automatically forward direct requests to the donation page interface
        response.sendRedirect(request.getContextPath() + "/donationForm.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Match user UI profile context 'nurir2099'
        Integer userID = (Integer) session.getAttribute("userID");
        if (userID == null) {
            userID = 2099; 
        }

        String itemCategory = request.getParameter("itemCategory"); 
        String frequency = request.getParameter("donationFrequency"); 
        String customAmountStr = request.getParameter("customAmount");
        String selectedAmountStr = request.getParameter("selectedAmount");
        String personalMessage = request.getParameter("personalMessage");

        String donationType = (itemCategory != null ? itemCategory : "Monetary") + " (" + (frequency != null ? frequency : "One-time") + ")";
        
        int amount = 0;
        try {
            if (customAmountStr != null && !customAmountStr.trim().isEmpty()) {
                amount = Integer.parseInt(customAmountStr.trim());
            } else if (selectedAmountStr != null && !selectedAmountStr.trim().isEmpty()) {
                amount = Integer.parseInt(selectedAmountStr.trim());
            }
        } catch (NumberFormatException e) {
            amount = 25; // Default safe fallback
        }

        DonationDAO dao = new DonationDAO();
        String donationID = dao.generateDonationID();
        Date donationDate = new Date(System.currentTimeMillis());

        Donation newDonation = new Donation(donationID, userID, donationType, amount, personalMessage, donationDate);

        try {
            boolean success = donationDAO.insertDonation(newDonation);
            if(success) {
                session.setAttribute("successMessage", "Thank you for your donation! ID: " + donationID);
            } else {
                session.setAttribute("errorMessage", "Processing error. Please try again.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (Exception ex) {
            Logger.getLogger(DonationServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        response.sendRedirect(request.getContextPath() +"/donationForm.jsp");
    }
}