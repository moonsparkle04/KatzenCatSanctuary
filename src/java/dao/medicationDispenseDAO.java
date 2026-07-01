package dao;

import model.medicationDispense;
import model.cat; // Ensure you have your cat model imported
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.treatmentPlan;
import util.DBConnection;
import static util.DBConnection.getConnection;

public class medicationDispenseDAO {
    /*private String jdbcURL = "jdbc:mysql://localhost:3307/katzen";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    protected Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Safe driver loading
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }*/

    
    public boolean createMedications(int catID, String medicationName, String dosage, String dispenseTime, String medicationNotes) throws Exception {
        
        String sql = "INSERT INTO medicationdispense (catID, medicationName, dosage, dispenseTime, medicationNotes) VALUES (?,?,?,?,?)";
               try (Connection conn = getConnection(); 
        
    PreparedStatement ps = conn.prepareStatement(sql)) {
   
                ps.setInt(1,catID);
                ps.setString(2,medicationName);
                ps.setString(3,dosage);
                ps.setString(4,dispenseTime);
                ps.setString(5,medicationNotes);
             
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
                }
    }

    
    public List<medicationDispense> getAllMedications() throws Exception {
    List<medicationDispense> list = new ArrayList<>();
    
    // Fixed with explicit spaces at the end of each concatenated line
    String sql = "SELECT m.*, c.catName, c.catStatus, tp.startDate, tp.endDate, tp.status "
               + "FROM medicationdispense m "
               + "LEFT JOIN cat c on m.catID = c.catID "
               + "LEFT JOIN treatmentplan tp on c.catID = tp.catID "
               + "WHERE c.catStatus = 'in treatment' "
               + "ORDER BY m.dispenseID DESC";
    
    try (Connection conn = getConnection(); 
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            medicationDispense md = new medicationDispense();
            cat c = new cat();
            treatmentPlan tp = new treatmentPlan();
            
            md.setDispenseID(rs.getInt("dispenseID"));
            c.setCatName(rs.getString("catName"));
            md.setMedicationName(rs.getString("medicationName"));
            md.setDosage(rs.getString("dosage"));
            md.setDispenseTime(rs.getString("dispenseTime"));
            md.setMedicationNotes(rs.getString("medicationNotes"));
            
            tp.setStartDate(rs.getDate("startDate"));
            tp.setEndDate(rs.getDate("endDate"));
            tp.setStatus(rs.getString("status"));
            
            md.setTreatmentPlan(tp);
            md.setCat(c);
            list.add(md);
        }
    } catch (SQLException e) { 
        e.printStackTrace(); 
    }
    return list;
}

    // REMOVED HARDCODE: Dynamic method to populate the drop-down list
    // REMOVED HARDCODE: Pulls ONLY cats that currently have an active treatment plan
// REMOVED HARDCODE: Pulls ONLY cats with an active 'In Treatment' record in the treatmentplan table
    public List<cat> getActiveCats() throws Exception {
        List<cat> list = new ArrayList<>();
        
        // Dynamic JOIN linking the cat table directly to your existing treatmentplan tracking table
//        String sql = "SELECT DISTINCT c.catID, c.catName, c.catStatus" +
//                     "FROM cat c " +
////                     "INNER JOIN treatmentplan tp ON c.catID = tp.catID " +
//                     "WHERE LOWER(c.catStatus) = 'in treatment' " +
//                     "ORDER BY c.catName ASC";

 String sql = "SELECT catID, catName, catStatus FROM cat WHERE LOWER(catStatus) IN ('in treatment') ORDER BY catName ASC";
                     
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
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
        return list;
    }
    public void updateStatus(int id) throws Exception {
        String sql = "UPDATE medicationdispense SET medicationName, dosage, dispenseTime, medicationNotes WHERE dispenseID = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "medicationName" );
            ps.setString(2, "dosage");
            ps.setString(3, "dispenseTime");
            ps.setString(4, "medicationNotes");
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }
    
    public void updateMedication(int dispenseID, int catID, String medicationName, String dosage, String dispenseTime, String medicationNotes) {
        // Modify columns matching your exact database schema names if needed
        String sql = "UPDATE medicationdispense SET catID = ?, medicationName = ?, dosage = ?, dispenseTime = ?, medicationNotes = ? WHERE dispenseID = ?";

        java.sql.Connection conn = null;
        java.sql.PreparedStatement ps = null;

        try {
            // Obtains the active database connection via your utility class
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(sql);

            // Bind form data values systematically into parameters
            ps.setInt(1, catID);
            ps.setString(2, medicationName);
            ps.setString(3, dosage);
            ps.setString(4, dispenseTime);
            ps.setString(5, medicationNotes);
            ps.setInt(6, dispenseID);

            int rowsUpdated = ps.executeUpdate();
            if (rowsUpdated > 0) {
                System.out.println("Prescription record " + dispenseID + " updated successfully inside Katzen DB.");
            }
        } catch (Exception e) {
            System.err.println("Error executing updateMedication for ID: " + dispenseID);
            e.printStackTrace();
        } finally {
            // Resource cleanup step to prevent database locking leaks
            try { if (ps != null) ps.close(); } catch (Exception e) { /* ignore */ }
            try { if (conn != null) conn.close(); } catch (Exception e) { /* ignore */ }
        }
    }
    
    public boolean deleteMedication(int id) throws Exception {
        String sql = "DELETE FROM medicationDispense WHERE dispenseID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}