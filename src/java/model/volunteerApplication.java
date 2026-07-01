/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author user-pc
 */

public class volunteerApplication {
    private int volunteerID;
    private int userID;
    private String fullname;
    private String email;
    private String phone;
    private String address;
    private String availability; // Comma-separated (e.g., "Weekday Mornings, Weekend Mornings")
    private String tasks;        // Comma-separated
    private String experience;
    private String skills;
    private String motivation;
    private String emergencyName;
    private String emergencyPhone;
    private String status;       // PENDING, APPROVED, REJECTED
    private user user;

    public user getUser() {
        return user;
    }

    public void setUser(user user) {
        this.user = user;
    }

    public String getEmail() {return email;}
    public void setEmail(String email) {this.email = email;}
    

    // Getters and Setters for all fields...
    public int getVolunteerID() { return volunteerID; }
    public void setVolunteerID(int volunteerID){ this.volunteerID = volunteerID; }
    
    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }
    
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    
    public String getAvailability() { return availability; }
    public void setAvailability(String availability) { this.availability = availability; }
    
    public String getTasks() { return tasks; }
    public void setTasks(String tasks) { this.tasks = tasks; }
    
    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }
    
    public String getSkills() { return skills; }
    public void setSkills(String skills) { this.skills = skills; }
    
    public String getMotivation() { return motivation; }
    public void setMotivation(String motivation) { this.motivation = motivation; }
    
    public String getEmergencyName() { return emergencyName; }
    public void setEmergencyName(String emergencyName) { this.emergencyName = emergencyName; }
    
    public String getEmergencyPhone() { return emergencyPhone; }
    public void setEmergencyPhone(String emergencyPhone) { this.emergencyPhone = emergencyPhone; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
