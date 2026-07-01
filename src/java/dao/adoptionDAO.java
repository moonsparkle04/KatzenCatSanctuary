/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author user-pc
 */

import util.DBConnection; // Use your existing DB connection class
import model.adoption;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.cat;
import model.user;

public class adoptionDAO {

    // Fetch all applications (Joining with cat table to get the name)
   // 1. Fetch all applications joining with the user and cat table
    public List<adoption> getAllApplications() throws Exception {
        List<adoption> list = new ArrayList<>();
        // Notice u.fullName matched with the user table column name
        String sql = "SELECT a.*, c.catName, u.fullName,u.address, u.phoneNumber FROM adoption a " +
                     "JOIN cat c ON a.catID = c.catID " +
                     "JOIN user u ON a.userID = u.userID " +
                     "ORDER BY a.adoptionID DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                adoption app = new adoption();
                cat c = new cat();
                user u = new user();
                app.setAdoptionID(rs.getInt("adoptionID"));
                app.setCatID(rs.getInt("catID"));
                app.setLivingSpace(rs.getString("livingSpace"));
                app.setAdoptionReason(rs.getString("adoptionReason"));
                
                app.setHouseholdComposition(rs.getString("householdComposition"));
                app.setOtherPets(rs.getString("otherPets"));
                app.setPreviousPets(rs.getString("previousPets"));
                app.setExperience(rs.getString("experience"));
                app.setAdoptionStatus(rs.getString("adoptionStatus"));
                
                //map cat fields
                c.setCatName(rs.getString("catName")); 
                
                //map user feilds                
                u.setPhoneNumber(rs.getString("phoneNumber"));
                u.setFullname(rs.getString("fullName")); 
                u.setAddress(rs.getString("address"));
                
                app.setCat(c);
                app.setUser(u);
                list.add(app);
            }
        }
        return list;
    }    // Method to save a new application
    public boolean insertApplication(adoption app) throws Exception {
        String sql = "INSERT INTO adoption (catID, livingSpace, adoptionReason, " +
                     "householdComposition, otherPets, previousPets, adoptionStatus, experience,  userID) " +
                     "VALUES (?, ?, ?, ?, ?, ?, 'PENDING', ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, app.getCatID());
            ps.setString(2, app.getLivingSpace());
            ps.setString(3, app.getAdoptionReason());
            ps.setString(4, app.getHouseholdComposition());
            ps.setString(5, app.getOtherPets());
            ps.setString(6, app.getPreviousPets());
            ps.setString(7, app.getExperience());
            ps.setInt(8, app.getUserID());

            return ps.executeUpdate() > 0;
        }
    }
    // Method to update application status (Approved/Rejected by Manager)
    public boolean updateStatus(int adoptionID, String status) throws Exception {
        String sql = "UPDATE adoption SET adoptionStatus = ? WHERE adoptionID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, adoptionID);
            return ps.executeUpdate() > 0;
        }
    }  
        public List<cat> getEligibleCats() throws Exception {
            List<cat> cats = new ArrayList<>();
            String sql = "SELECT * FROM cat WHERE catStatus = 'ELIGIBLE'";

            try (Connection conn = DBConnection.getConnection();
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
                    c.setCatImage(rs.getString("catImage"));
                    cats.add(c);
                }
            }
            return cats;
        }
        
        public int countByStatus(String status) throws Exception {
            int count = 0;
            String sql = "SELECT COUNT(*) FROM adoption WHERE adoptionStatus = 'PENDING'";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, status);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) count = rs.getInt(1);
                }
            } catch (SQLException e) { e.printStackTrace(); }
            return count;
        }
    
    // Fetch applications for a specific user
    public List<adoption> getApplicationsByUserId(int userId) throws Exception {
        List<adoption> list = new ArrayList<>();
        String sql = "SELECT a.*, c.catImage, c.catName, u.address, u.phoneNumber FROM adoption a " +
                     "JOIN cat c ON a.catID = c.catID " +
                     "JOIN user u ON a.userID = u.userID " +
                     "WHERE a.userID = ? ORDER BY a.adoptionID DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    adoption app = new adoption();
                    cat c = new cat();
                    user u = new user();
                    app.setAdoptionID(rs.getInt("adoptionID"));
                    app.setCatID(rs.getInt("catID"));
                    app.setLivingSpace(rs.getString("livingSpace"));
                    app.setHouseholdComposition(rs.getString("householdComposition"));
                    app.setOtherPets(rs.getString("otherPets"));
                    app.setPreviousPets(rs.getString("previousPets"));
                    app.setExperience(rs.getString("experience"));
                    app.setAdoptionReason(rs.getString("adoptionReason"));               
                    app.setAdoptionStatus(rs.getString("adoptionStatus"));
                    
                    c.setCatName(rs.getString("catName"));
                    c.setCatImage(rs.getString("catImage"));
                    u.setAddress(rs.getString("address"));
                    u.setPhoneNumber(rs.getString("phoneNumber"));
                    
                    app.setCat(c);
                    app.setUser(u);
                    list.add(app);
                }
            }
        }
        return list;
    }
    public boolean deleteApplication(int id) throws Exception {
        String sql = "DELETE FROM adoption WHERE adoptionID = ? AND adoptionStatus = 'PENDING'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateApplication(adoption app) throws Exception {
    String sql = "UPDATE adoption SET livingSpace=?, adoptionReason=?, householdComposition=?, " +
                 "otherPets=?, PreviousPets=?, experience=? WHERE adoptionID=? AND adoptionStatus='PENDING'";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, app.getLivingSpace());
        ps.setString(2, app.getAdoptionReason());
        //ps.setString(3, app.getAddress());
        ps.setString(3, app.getHouseholdComposition());
        ps.setString(4, app.getOtherPets());
        ps.setString(5, app.getPreviousPets());
        ps.setString(6, app.getExperience());
        ps.setInt(7, app.getAdoptionID());
        return ps.executeUpdate() > 0;
    }
    }    
}