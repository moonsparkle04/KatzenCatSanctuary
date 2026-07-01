package model;



/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.DBConnection;
/**
 *
 * @author user-pc
 */
@WebServlet(urlPatterns = {"/surrenderingApplication"})
public class surrenderingApplication{
    
    private int surrenderingID;
    private int userID;
    private String catName;
    private int catAge;
    private String reason;
    private String healthCondition;
    private String catBehavior;
    private String vaccineStatus;
    private String spayedNeutered;
    private String address;
    private int phoneNumber;
    private int emergencyPhone;
    private String breed;
    private String gender;
    private String applicationStatus;
    private Timestamp sentTime;
    private String fullname;
    private String health_image_path;
    private String email;
    
    public String getEmail() {return email;}
    public void setEmail(String email) {this.email = email;}
    
    public String getHealth_Image_Path() {return health_image_path;}
    public void setHealth_Image_Path(String health_image_path){this.health_image_path = health_image_path;}
    
    public String getFullname() {return fullname;}
    public void setFullname(String fullname){this.fullname = fullname;}
    
    public int getSurrenderingID(){return surrenderingID;}
    public void setSurrenderingID(int surrenderingID){this.surrenderingID = surrenderingID;}
    
    public int getUserID(){return userID;}
    public void setUserID(int userID){this.userID = userID;}
    
    public String getCatName(){return catName;}
    public void setCatName(String catName){this.catName = catName;}
    
    public int getCatAge(){return catAge;}
    public void setCatAge(int catAge){this.catAge = catAge;}
    
    public String getReason(){return reason;}
    public void setReason(String reason){this.reason = reason;}
    
    public String getHealthCondition(){return healthCondition;}
    public void setHealthCondition(String healthCondition){this.healthCondition = healthCondition;}
    
    public String getCatBehavior(){return catBehavior;}
    public void setCatBehavior(String catBehavior){this.catBehavior = catBehavior;}
    
    public String getVaccineStatus(){return vaccineStatus;}
    public void setVaccineStatus(String vaccineStatus){this.vaccineStatus = vaccineStatus;}
    
    public String getSpayedNeutered(){return spayedNeutered;}
    public void setSpayedNeutered(String spayedNeutered){this.spayedNeutered = spayedNeutered;}
    
    public String getAddress(){return address;}
    public void setAddress(String address){this.address = address;}
    
    public int getPhoneNumber(){return phoneNumber;}
    public void setPhoneNumber(int phoneNumber){this.phoneNumber = phoneNumber;}
    
    public int getEmergencyPhone(){return emergencyPhone;}
    public void setEmergencyPhone(int emergencyPhone){this.emergencyPhone = emergencyPhone;}
    
    public String getBreed(){return breed;}
    public void setBreed(String breed){this.breed = breed;}
    
    public String getGender(){return gender;}
    public void setGender(String gender){this.gender = gender;}
    
    public String getApplicationStatus(){return applicationStatus;}
    public void setApplicationStatus(String applicationStatus){this.applicationStatus = applicationStatus;}
    
    public Timestamp getSentTime(){return sentTime;}
    public void setSentTime(Timestamp sentTime){this.sentTime = sentTime;}
    
}