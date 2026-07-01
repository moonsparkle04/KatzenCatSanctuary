/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author user-pc
 */

import java.io.Serializable;
import java.sql.Date;

public class Donation implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private String donationID;
    private int userID;
    private String donationType; // Will combine item category & frequency
    private int amount;
    private String personalMessage;
    private Date donationDate;

    // Default Constructor
    public Donation() {}

    // Parameterized Constructor
    public Donation(String donationID, int userID, String donationType, int amount, String personalMessage, Date donationDate) {
        this.donationID = donationID;
        this.userID = userID;
        this.donationType = donationType;
        this.amount = amount;
        this.personalMessage = personalMessage;
        this.donationDate = donationDate;
    }

    // Getters and Setters
    public String getDonationID() { return donationID; }
    public void setDonationID(String donationID) { this.donationID = donationID; }

    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }

    public String getDonationType() { return donationType; }
    public void setDonationType(String donationType) { this.donationType = donationType; }

    public int getAmount() { return amount; }
    public void setAmount(int amount) { this.amount = amount; }

    public String getPersonalMessage() { return personalMessage; }
    public void setPersonalMessage(String personalMessage) { this.personalMessage = personalMessage; }

    public Date getDonationDate() { return donationDate; }
    public void setDonationDate(Date donationDate) { this.donationDate = donationDate; }
}
