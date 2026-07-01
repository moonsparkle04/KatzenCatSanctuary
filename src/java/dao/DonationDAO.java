/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author user-pc
 */

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Random;
import model.Donation;
import static util.DBConnection.getConnection;

public class DonationDAO {

    // Helper to generate an alphanumeric DonationID (e.g., DN8492) matching varchar(10)
    public String generateDonationID() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        StringBuilder sb = new StringBuilder("DN");
        Random random = new Random();
        for (int i = 0; i < 6; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        return sb.toString();
    }

    public boolean insertDonation(Donation donation) throws SQLException, Exception {
        String INSERT_DONATION_SQL = "INSERT INTO donation (donationID, userID, donationType, amount, personalMessage, donationDate) VALUES (?, ?, ?, ?, ?, ?);";
        boolean rowInserted = false;
        
        try (Connection connection = getConnection(); 
             PreparedStatement ps = connection.prepareStatement(INSERT_DONATION_SQL)) {
            
            ps.setString(1, donation.getDonationID());
            ps.setInt(2, donation.getUserID());
            ps.setString(3, donation.getDonationType());
            ps.setInt(4, donation.getAmount());
            ps.setString(5, donation.getPersonalMessage());
            ps.setDate(6, donation.getDonationDate());
            
            rowInserted = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowInserted;
    }
}