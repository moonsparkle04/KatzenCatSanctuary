import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import util.DBConnection; // Fixed: Standard package import instead of a static method import block

//@WebServlet(name = "ManagerDonationServlet",urlPatterns = {"/managerDonation"})
public class ManagerDonationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        double totalDonations = 0.0;
        double averageDonation = 0.0;
        int monthlyDonorsCount = 0;
        List<Map<String, Object>> recentDonations = new ArrayList<>();

        // Connect using the customized s70302_katzen schema credentials
        try (Connection conn = DBConnection.getConnection()) {
            
            // 1. Calculate KPI: Total Donations for the Current Month
            String totalSQL = "SELECT SUM(amount) FROM donation WHERE MONTH(donationDate) = MONTH(CURRENT_DATE()) AND YEAR(donationDate) = YEAR(CURRENT_DATE())";
            try (PreparedStatement ps = conn.prepareStatement(totalSQL); 
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    totalDonations = rs.getDouble(1);
                }
            } // Fixed: Removed the rogue opening curly brace that broke execution loops here

            // 2. Calculate KPI: Average Donation amount across all time
            String avgSQL = "SELECT AVG(amount) FROM donation";
            try (PreparedStatement ps = conn.prepareStatement(avgSQL); 
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    averageDonation = rs.getDouble(1);
                }
            }

            // 3. Calculate KPI: Unique recurring/monthly donor count
            String donorsSQL = "SELECT COUNT(DISTINCT userID) FROM donation WHERE donationType LIKE '%Monthly%'";
            try (PreparedStatement ps = conn.prepareStatement(donorsSQL); 
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    monthlyDonorsCount = rs.getInt(1);
                }
            }

            // 4. Fetch Donation List joined with User details to pull actual donor names
            String listSQL = "SELECT d.donationID, d.donationType, d.amount, d.personalMessage, d.donationDate, u.fullName " +
                             "FROM donation d " +
                             "LEFT JOIN user u ON d.userID = u.userID " +
                             "ORDER BY d.donationDate DESC, d.donationID DESC";
            
            try (PreparedStatement ps = conn.prepareStatement(listSQL); 
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("donationID", rs.getString("donationID"));
                    row.put("donationType", rs.getString("donationType"));
                    row.put("amount", rs.getDouble("amount"));
                    row.put("personalMessage", rs.getString("personalMessage"));
                    row.put("donationDate", rs.getDate("donationDate"));
                    
                    String name = rs.getString("fullName");
                    if (name == null || name.trim().isEmpty()) {
                        name = "Anonymous Donor";
                    }
                    row.put("donorName", name);
                    
                    recentDonations.add(row);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } catch (Exception ex) {
            Logger.getLogger(ManagerDonationServlet.class.getName()).log(Level.SEVERE, "Context data assembly crashed", ex);
        }

        // Pass variables downstream into the view layer context
        request.setAttribute("totalDonations", totalDonations);
        request.setAttribute("averageDonation", averageDonation);
        request.setAttribute("monthlyDonorsCount", monthlyDonorsCount);
        request.setAttribute("recentDonations", recentDonations);

        request.getRequestDispatcher(request.getContextPath() + "/managerDonation.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}