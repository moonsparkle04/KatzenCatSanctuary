/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import util.DBConnection;
import util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import static util.DBConnection.getConnection;
import java.sql.SQLException;
import model.cat;

/**
 *
 * @author user-pc
 */
public class catDAO {
    
    public int getTotalCatCount() throws Exception{
        int count = 0;
        String sql = "SELECT COUNT(*) FROM cat WHERE catStatus != 'ADOPTED'";
        
        try (Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()){
            
            if(rs.next()){
                count = rs.getInt(1);
            }
        } catch (SQLException e){
                System.err.println("Database Error in getTotalCatCount: " + e.getMessage());
                }
        return count;
        
    }
    
    public List<cat> searchCats(String query) throws Exception {
        List<cat> cats = new ArrayList<>();
        // This query looks for the search term in Name, Breed, and ID
        String sql = "SELECT * FROM cat WHERE catName LIKE ? OR catBreed LIKE ? OR CAST(catID AS CHAR) LIKE ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String searchTerm = "%" + query + "%";
            ps.setString(1, searchTerm);
            ps.setString(2, searchTerm);
            ps.setString(3, searchTerm);

            ResultSet rs = ps.executeQuery();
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
                cats.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cats;
    }
    
    public List<cat> getCatsByStatus(String status) {
        List<cat> list = new ArrayList<>();
        // Make sure table names match your MySQL schema (e.g., cats or cat)
        String sql = "SELECT catID, catName FROM cat WHERE catStatus = ?"; 
        
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    cat c = new cat();
                    // Using your exact model setters:
                    c.setCatID(rs.getInt("catID"));
                    c.setCatName(rs.getString("catName"));
                    list.add(c);
                }
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return list;
    }

    // 2. Fetch a cat's name using its ID (needed when saving a new treatment plan)
    public String getCatNameById(int catId) {
        String sql = "SELECT catName FROM cat WHERE catID = ?";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, catId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("catName");
                }
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return "Unknown Cat"; // Fallback safety string
    }
    
    public void deleteCat(int id) throws Exception {
        String sql = "DELETE FROM cat WHERE catID =?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
    
    public List<cat> getCatsForTreatment(){
        List<cat> list = new ArrayList<>();
        String sql = "SELECT catID, catName FROM cat WHERE catStatus IN ('in treatment', 'eligible' ORDER BY catName ASC";
        
        try (Connection conn = getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()){
                    
                while (rs.next()){
                    cat c = new cat();
                    c.setCatID(rs.getInt("catID"));
                    c.setCatName(rs.getString("catName"));
                    list.add(c);
                }
        } catch (Exception e){
            e.printStackTrace();
        }
        return list;
    }
    
}
