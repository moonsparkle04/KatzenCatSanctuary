package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.treatmentPlan;
import model.cat;
import static util.DBConnection.getConnection;

public class treatmentPlanDAO {

    /*private Connection getConnection() throws SQLException {
        String url = "jdbc:mysql://localhost:3307/katzen"; 
        String username = "root"; 
        String password = "root"; 
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(url, username, password);
    }*/

    // Pulls all treatment plans with an optional search query filter
    public List<treatmentPlan> getAllTreatmentPlans(String searchQuery) throws Exception {
        List<treatmentPlan> list = new ArrayList<>();
        String sql = "SELECT tp.*, c.catName, c.catImage FROM treatmentplan tp " +
                     "JOIN cat c ON tp.catID = c.catID ";
        
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            sql += "WHERE c.catName LIKE ? OR c.catBreed LIKE ? OR tp.conditionDiagnosed LIKE ?";
        }
        
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                String bindQuery = "%" + searchQuery.trim() + "%";
                ps.setString(1, bindQuery);
                ps.setString(2, bindQuery);
                ps.setString(3, bindQuery);
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    treatmentPlan plan = new treatmentPlan();
                    cat c = new cat();
                    plan.setTreatmentID(rs.getInt("treatmentID"));
                    plan.setCatID(rs.getInt("catID")); 
                    plan.setCatName(rs.getString("catName"));
                    
                    // FIX: Maps database column 'condition_diagnosed' cleanly to object parameters
                    plan.setCondition(rs.getString("conditionDiagnosed"));
                    plan.setConditionDiagnosed(rs.getString("conditionDiagnosed"));
                    
                    plan.setTreatmentType(rs.getString("treatmentType"));
                    plan.setStartDate(rs.getDate("startDate"));
                    plan.setEndDate(rs.getDate("endDate"));
                    plan.setStatus(rs.getString("status"));
                    plan.setNotes(rs.getString("notes"));
                    c.setCatImage(rs.getString("catImage"));
                    
                    plan.setCat(c);
                    list.add(plan);
                    
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Pulls dropdown profiles cleanly using singular 'cat' table for the Add Modal dropdown
    public List<cat> getEligibleAndInTreatmentCats() {
        List<cat> list = new ArrayList<>();
        String sql = "SELECT catID, catName, catStatus FROM cat WHERE LOWER(catStatus) IN ('in treatment', 'eligible') ORDER BY catName ASC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                cat c = new cat();
                c.setCatID(rs.getInt("catID"));
                c.setCatName(rs.getString("catName"));
                c.setCatStatus(rs.getString("catStatus")); 
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Fetches every single cat in the database to build the front-end JavaScript look-up map structure
    public List<cat> getAllCats() throws Exception {
        List<cat> list = new ArrayList<>();
        String sql = "SELECT catID, catName, catAge, catGender, catBreed, catStatus, " +
                     "healthCondition, catBehavior, vaccineStatus, spayedNeutered, catImage FROM cat ORDER BY catName ASC";
        
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                cat c = new cat();
                c.setCatID(rs.getInt("catID"));
                c.setCatName(rs.getString("catName")); 
                c.setCatAge(rs.getInt("catAge"));
                c.setCatGender(rs.getString("catGender"));
                c.setCatBreed(rs.getString("catBreed"));
                c.setCatStatus(rs.getString("catStatus"));
                c.setHealthCondition(rs.getString("healthCondition"));
                c.setCatBehavior(rs.getString("catBehavior"));
                c.setVaccineStatus(rs.getString("vaccineStatus"));
                c.setSpayedNeutered(rs.getString("spayedNeutered"));
                c.setCatImage(rs.getString("catImage"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Handles adding a new treatment plan to the database table
    public boolean addTreatmentPlan(String condition, String treatmentType, String startDate, String endDate, String status, String notes, int catId) throws Exception {
        // FIX: Changed conditionDiagnosed to condition_diagnosed to match database columns
        String sql = "INSERT INTO treatmentplan " + "(conditionDiagnosed, treatmentType, " + "startDate, endDate, status, notes, catId) " + "VALUES (?, ?, ?, ?, ?, ?, ?)";       
        try (Connection conn = getConnection(); 
           PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, condition);
            ps.setString(2, treatmentType);
            ps.setString(3, startDate);
            
            if (endDate == null || endDate.trim().isEmpty()) {
                ps.setNull(4, java.sql.Types.DATE);
            } else {
                ps.setString(4, endDate);
            }
            
            ps.setString(5, status);
            ps.setString(6, notes);
            ps.setInt(7, catId);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Handles modifying records of existing treatments
    public boolean updateTreatmentPlan(int planId, String condition, String treatmentType, String startDate, String endDate, String status, String notes) throws Exception {
        // FIX: Changed conditionDiagnosed to condition_diagnosed to match database columns
        String sql = "UPDATE treatmentplan " + "SET conditionDiagnosed=?, " + "treatmentType=?, " + "startDate=?, " + "endDate=?, " + "status=?, " + "notes=? " + "WHERE treatmentID=?";
        try (Connection conn = getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, condition);
            ps.setString(2, treatmentType);
            ps.setString(3, startDate);
            if (endDate == null || endDate.trim().isEmpty()) {
                ps.setNull(4, java.sql.Types.DATE);
            } else {
                ps.setString(4, endDate);
            }
            ps.setString(5, status);
            ps.setString(6, notes);
            ps.setInt(7, planId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Handles complete removal of treatment records
    public boolean deleteTreatmentPlan(int treatmentId) throws Exception {
        String sql = "DELETE FROM treatmentplan WHERE treatmentID = ?";
        try (Connection conn = getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, treatmentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}