package dao;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */


import java.sql.*;

import model.surrenderingApplication;
import util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import static util.DBConnection.getConnection;

public class surrenderDAO {

    // ==========================
    // SAVE USER SUBMISSION
    // ==========================
   public void save(surrenderingApplication app) throws Exception {
        String sql = "INSERT INTO surrendering " +
                     "(userID, catName, catAge, breed, reason, healthCondition, catBehavior, " +
                     "vaccineStatus, spayedNeutered, address, phoneNumber, emergencyPhone, gender, applicationStatus) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING')";
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, app.getUserID());
        ps.setString(2, app.getCatName());
        ps.setInt(3, app.getCatAge());
        ps.setString(4, app.getBreed());
        ps.setString(5, app.getReason());
        ps.setString(6, app.getHealthCondition());
        ps.setString(7, app.getCatBehavior());
        ps.setString(8, app.getVaccineStatus());
        ps.setString(9, app.getSpayedNeutered());
        ps.setString(10, app.getAddress());
        ps.setInt(11, app.getPhoneNumber());
        ps.setInt(12, app.getEmergencyPhone());
        ps.setString(13, app.getGender());
        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    // ==========================
    // USER: VIEW OWN APPLICATIONS
    // ==========================
    public List<surrenderingApplication> getApplicationsByUser(int userID) throws Exception {

        List<surrenderingApplication> list = new ArrayList<>();

        String sql = "SELECT s.*, u.email, u.fullname " +
             "FROM surrendering s " +
             "LEFT JOIN user u ON s.userID = u.userID " +
             "WHERE s.userID = ? ORDER BY s.sentTime DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             ps.setInt(1, userID);
             try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    surrenderingApplication app = new surrenderingApplication();
                    app.setSurrenderingID(rs.getInt("surrenderingID"));
                    app.setUserID(rs.getInt("userID"));
                    app.setFullname(rs.getString("fullname"));
                    app.setEmail(rs.getString("email")); // Use the joined email
                    app.setCatName(rs.getString("catName"));
                    app.setCatAge(rs.getInt("catAge"));
                    app.setBreed(rs.getString("breed"));
                    app.setReason(rs.getString("reason"));
                    app.setHealthCondition(rs.getString("healthCondition"));
                    app.setCatBehavior(rs.getString("catBehavior"));
                    app.setVaccineStatus(rs.getString("vaccineStatus"));
                    app.setSpayedNeutered(rs.getString("spayedNeutered"));
                    app.setGender(rs.getString("gender"));
                    app.setAddress(rs.getString("address"));
                    app.setPhoneNumber(rs.getInt("phoneNumber"));
                    app.setEmergencyPhone(rs.getInt("emergencyPhone"));
                    app.setApplicationStatus(rs.getString("applicationStatus"));
                    app.setSentTime(rs.getTimestamp("sentTime"));
                    app.setHealth_Image_Path(rs.getString("health_image_path"));

                    list.add(app);
                }
            }
        return list;
        }
    }

    // ==========================
    // USER: DELETE OWN PENDING APPLICATION
    // ==========================
    public void deleteApplication(int surrenderID) throws Exception {
        String sql = "DELETE FROM surrendering WHERE surrenderingID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, surrenderID);
            ps.executeUpdate();
        }
    }

    // ==========================
    // MANAGER: VIEW PENDING APPLICATIONS
    // ==========================
    public List<surrenderingApplication> getPendingApplications() throws Exception {
        List<surrenderingApplication> list = new ArrayList<>();

        // Fixed: Added missing commas, removed duplicate phoneNumber/emergencyPhone, 
        // and ensured u.email is selected correctly.
        String sql = "SELECT s.*, u.email, u.fullname " +
             "FROM surrendering s " +
             "LEFT JOIN user u ON s.userID = u.userID " +
             "WHERE s.applicationStatus = 'PENDING' ORDER BY s.sentTime DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                surrenderingApplication app = new surrenderingApplication();
                app.setSurrenderingID(rs.getInt("surrenderingID"));
                app.setUserID(rs.getInt("userID"));
                app.setFullname(rs.getString("fullname"));
                app.setEmail(rs.getString("email")); // Use the joined email
                app.setCatName(rs.getString("catName"));
                app.setCatAge(rs.getInt("catAge"));
                app.setBreed(rs.getString("breed"));
                app.setReason(rs.getString("reason"));
                app.setHealthCondition(rs.getString("healthCondition"));
                app.setCatBehavior(rs.getString("catBehavior"));
                app.setVaccineStatus(rs.getString("vaccineStatus"));
                app.setSpayedNeutered(rs.getString("spayedNeutered"));
                app.setGender(rs.getString("gender"));
                app.setAddress(rs.getString("address"));
                app.setPhoneNumber(rs.getInt("phoneNumber"));
                app.setEmergencyPhone(rs.getInt("emergencyPhone"));
                app.setApplicationStatus(rs.getString("applicationStatus"));
                app.setSentTime(rs.getTimestamp("sentTime"));

                list.add(app);
            }
        }
        return list;
    }
    
    public List<surrenderingApplication> getAllApplicationsForManager() throws Exception {
    List<surrenderingApplication> list = new ArrayList<>();
    // SQL JOIN to get the fullName from the user table
    String sql = "SELECT s.*, u.fullName FROM surrendering s " +
                 "JOIN user u ON s.userID = u.userID " +
                 "ORDER BY s.sentTime DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            surrenderingApplication app = new surrenderingApplication();
            app.setSurrenderingID(rs.getInt("surrenderingID"));
            app.setUserID(rs.getInt("userID"));
            app.setFullname(rs.getString("fullName")); // This populates the name
            app.setCatName(rs.getString("catName"));
            app.setCatAge(rs.getInt("catAge"));
            app.setBreed(rs.getString("breed"));
            app.setReason(rs.getString("reason"));
            app.setHealthCondition(rs.getString("healthCondition"));
            app.setCatBehavior(rs.getString("catBehavior"));
            app.setVaccineStatus(rs.getString("vaccineStatus"));
            app.setSpayedNeutered(rs.getString("spayedNeutered"));
            app.setAddress(rs.getString("address"));
            app.setPhoneNumber(rs.getInt("phoneNumber"));
            app.setEmergencyPhone(rs.getInt("emergencyPhone"));
            app.setGender(rs.getString("gender"));
            app.setApplicationStatus(rs.getString("applicationStatus"));
            app.setSentTime(rs.getTimestamp("sentTime"));
            list.add(app);
        }
    }
    return list;
}
    
    public void updateStatus(int id, String status) throws Exception {
        String sql = "UPDATE surrendering SET applicationStatus = ? WHERE surrenderingID = ?";
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, status); // Sets status to 'APPROVED' or 'REJECTED'
        ps.setInt(2, id);       // Finds the specific application
        ps.executeUpdate();
        surrenderDAO  dao = new surrenderDAO();
        
        ps.close();
        conn.close();
    }

    // ==========================
    // MANAGER: APPROVE / REJECT
    // ==========================
   public boolean updateApplicationStatus(int id, String status) throws Exception {
        String sql = "UPDATE surrendering SET applicationStatus = ? WHERE surrenderingID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status); // APPROVED / REJECTED
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;
        }
    }
    // ==========================
    // DASHBOARD COUNTS (OPTIONAL)
    // ==========================
    public int countByStatus(String status) throws Exception {

        String sql = "SELECT COUNT(*) FROM surrendering WHERE applicationStatus = ?";

        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, status);

        ResultSet rs = ps.executeQuery();

        int count = 0;
        if (rs.next()) {
            count = rs.getInt(1);
        }

        rs.close();
        ps.close();
        conn.close();

        return count;
    }
    
    //SUBMIT//
    public void submitApplication(surrenderingApplication app ) throws Exception {
        String sql = "INSERT INTO surrendering " +
                "(userID, catName, reason, healthCondition, catBehavior, vaccineStatus, " +
                "spayedNeutered, address, phoneNumber, emergencyPhone, catAge, breed, gender, applicationStatus,health_image_path) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING',?)";
        
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setInt(1, app.getUserID());
        ps.setString(2, app.getCatName());
        ps.setString(3, app.getReason());
        ps.setString(4, app.getHealthCondition());
        ps.setString(5, app.getCatBehavior());
        ps.setString(6, app.getVaccineStatus());
        ps.setString(7, app.getSpayedNeutered());
        ps.setString(8, app.getAddress());
        ps.setInt(9, app.getPhoneNumber());
        ps.setInt(10, app.getEmergencyPhone());
        ps.setInt(11, app.getCatAge());
        ps.setString(12, app.getBreed());
        ps.setString(13, app.getGender());
        ps.setString(14, app.getHealth_Image_Path());

        ps.executeUpdate();

        ps.close();
        conn.close();
    }
    
    public boolean saveSurrenderHealth(String condition, String imagePath) throws Exception{
        String sql = "INSERT INTO surrendering (healthCondition, health_image_path) VALUES (?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql)){
            
            
            ps.setString(1,condition);
            ps.setString(2, imagePath);
            
            return ps.executeUpdate() > 0;
        }catch (SQLException e){
                e.printStackTrace();
                return false;
        }
    }
    
    // update application information//
    public void updateApplication(surrenderingApplication app) throws Exception {

        String sql = "UPDATE surrendering SET catName=?, catAge=?, breed=?, reason=?, healthCondition=?, catBehavior=?,"
                + " vaccineStatus=?, spayedNeutered=?, address=?, phoneNumber=?, emergencyPhone=? " +
                     "WHERE surrenderingID=?";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, app.getCatName());
        ps.setInt(2, app.getCatAge());
        ps.setString(3, app.getBreed());
        ps.setString(4, app.getReason());
        ps.setString(5, app.getHealthCondition());
        ps.setString(6, app.getCatBehavior());
        ps. setString(7, app.getVaccineStatus());
        ps.setString(8, app.getSpayedNeutered());
        ps.setString(9, app.getAddress());
        ps.setInt(10, app.getPhoneNumber());
        ps.setInt(11, app.getEmergencyPhone());
        ps.setInt(12, app.getSurrenderingID());

        ps.executeUpdate();
        
        }

    }
    
    public List<surrenderingApplication> getAllApplications() throws Exception {
        List<surrenderingApplication> list = new ArrayList<>();
        // Select everything regardless of status [cite: 12]
        String sql = "SELECT * FROM surrendering ORDER BY sentTime DESC"; 

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                surrenderingApplication app = new surrenderingApplication();
                app.setSurrenderingID(rs.getInt("surrenderingID"));
                app.setCatName(rs.getString("catName"));
                app.setBreed(rs.getString("breed"));
                app.setCatAge(rs.getInt("catAge"));
                app.setReason(rs.getString("reason"));
                app.setHealthCondition(rs.getString("healthCondition"));
                app.setPhoneNumber(rs.getInt("phoneNumber"));
                app.setAddress(rs.getString("address"));
                app.setSentTime(rs.getTimestamp("sentTime"));
                // Ensure you are getting the status from the database [cite: 12, 13]
                app.setApplicationStatus(rs.getString("applicationStatus")); 
                list.add(app);
            }
        }
        return list;
    }


}

    

