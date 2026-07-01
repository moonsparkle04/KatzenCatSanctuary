package dao;

import util.DBConnection;
import model.volunteerApplication;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.user;

public class volunteerDAO {

    // Insert a new application into the database
    public void insertApplication(volunteerApplication app) throws Exception {
        String sql = "INSERT INTO volunteering (userID, " +
                     "availability, tasks, experience, skills, motivation, " +
                     " status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, app.getUserID());
            ps.setString(2, app.getAvailability());
            ps.setString(3, app.getTasks());
            ps.setString(4, app.getExperience());
            ps.setString(5, app.getSkills());
            ps.setString(6, app.getMotivation());
            ps.setString(7, app.getStatus()); // Usually "PENDING"

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error saving volunteer application: " + e.getMessage());
        }
    }

    // NEW METHOD: Fetch applications submitted by a specific logged-in user
    public List<volunteerApplication> getApplicationsByUser(int userID) throws Exception {
        List<volunteerApplication> list = new ArrayList<>();
        String sql = "SELECT * FROM volunteering WHERE userID = ? ORDER BY volunteerID DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userID);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    volunteerApplication app = mapResultSetToApplication(rs);
                    list.add(app);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching user's volunteer applications: " + e.getMessage());
        }
        return list;
    }

    // NEW METHOD: Update an existing application's details (User Edit Flow)
    public boolean updateApplication(volunteerApplication app) throws Exception {
    // Matches your columns: availability, tasks, experience, skills, motivation, status WHERE volunteerID
    String query = "UPDATE volunteering SET availability = ?, tasks = ?, experience = ?, skills = ?, motivation = ? WHERE volunteerID = ?";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(query)) {
        
        ps.setString(1, app.getAvailability());
        ps.setString(2, app.getTasks());
        ps.setString(3, app.getExperience());
        ps.setString(4, app.getSkills());
        ps.setString(5, app.getMotivation());
        //ps.setString(6,app.getStatus());
         // Synchronized with column #8 (varchar(20))
        ps.setInt(6, app.getVolunteerID());   // Matches primary key #1 (int)
        
        return ps.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

// DELETE method remains clean and matches volunteerID primary key
public boolean deleteApplication(int volunteerID) throws Exception {
    String query = "DELETE FROM volunteering WHERE volunteerID = ?";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(query)) {
        
        ps.setInt(1, volunteerID);
        return ps.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}    

    // Fetch all applications (for the Manager View)
    public List<volunteerApplication> getAllApplications() throws Exception {
        List<volunteerApplication> list = new ArrayList<>();
        String sql = "SELECT v.*, u.fullname, u.email, u.phoneNumber, u.address "
               + "FROM volunteering v "
               + "JOIN user u ON v.userID = u.userID "
               + "ORDER BY v.volunteerID DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

         
            while (rs.next()) {
                 volunteerApplication app = new volunteerApplication();
        user u  = new user();
        
        app.setVolunteerID(rs.getInt("volunteerID"));
        u.setUserID(rs.getInt("userID"));
        u.setFullname(rs.getString("fullname"));
        u.setEmail(rs.getString("email"));
        u.setPhoneNumber(rs.getString("phoneNumber"));
        u.setAddress(rs.getString("address"));
        app.setAvailability(rs.getString("availability"));
        app.setTasks(rs.getString("tasks"));
        app.setExperience(rs.getString("experience"));
        app.setSkills(rs.getString("skills"));
        app.setMotivation(rs.getString("motivation"));
        
        app.setStatus(rs.getString("status"));
        app.setUser(u);

                list.add(app);
            }
        }
        return list;
    }

    // Update application status (Manager Approve/Reject Flow)
    public boolean updateStatus(int volunteerID, String status) throws Exception {
        String sql = "UPDATE volunteering SET status = ? WHERE volunteerID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setInt(2, volunteerID);
            
            return ps.executeUpdate() > 0;
        }
    }

    // PRIVATE HELPER: Extracted mapping to keep code DRY (Don't Repeat Yourself)
    private volunteerApplication mapResultSetToApplication(ResultSet rs) throws SQLException {
        volunteerApplication app = new volunteerApplication();
        user u  = new user();
        
        app.setVolunteerID(rs.getInt("volunteerID"));
        u.setUserID(rs.getInt("userID"));
        //u.setFullname(rs.getString("fullname"));
        //u.setEmail(rs.getString("email"));
        //u.setPhoneNumber(rs.getString("phoneNumber"));
        //u.setAddress(rs.getString("Address"));
        app.setAvailability(rs.getString("availability"));
        app.setTasks(rs.getString("tasks"));
        app.setExperience(rs.getString("experience"));
        app.setSkills(rs.getString("skills"));
        app.setMotivation(rs.getString("motivation"));
        
        app.setStatus(rs.getString("status"));
        app.setUser(u);
        return app;
    }
    
    public List<volunteerApplication> getApplicationsByUserId(int userID) throws Exception {
        List<volunteerApplication> list = new ArrayList<>();
        String sql = "SELECT * FROM volunteering WHERE userID = ? ORDER BY volunteerID DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userID);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    volunteerApplication app = new volunteerApplication();
                    // Map your table columns exactly to your model configuration
                    
                    app.setTasks(rs.getString("tasks"));
                    app.setAvailability(rs.getString("availability"));
                    app.setStatus(rs.getString("status")); // structural fallback default row string: 'PENDING'
                    app.setExperience(rs.getString("experience"));
                    app.setSkills(rs.getString("skills"));


                    list.add(app);
                }
            }
        }
        return list;
    }
}