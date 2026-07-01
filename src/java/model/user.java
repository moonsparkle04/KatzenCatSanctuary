/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author user-pc
 */
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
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

public class user{
    private int userID;
    private String role;
    private String fullname;
    private String email;
    private String username;
    private String phoneNumber;
    private String emergencyPhone;
    private String address;
    private String password;
    
    public int getUserID() {return userID;}
    public void setUserID(int userID){this.userID = userID;}
    
    public String getRole() {return role;}
    public void setRole(String role){this.role = role;}
    
    public String getFullname() {return fullname;}
    public void setFullname(String fullname){this.fullname = fullname;}
    
    public String getEmail() {return email;}
    public void setEmail(String email){this.email = email;}
    
    public String getUsername() {return username;}
    public void setUsername(String username){this.username = username;}
    
    public String getPhoneNumber() {return phoneNumber;}
    public void setPhoneNumber(String phoneNumber){this.phoneNumber = phoneNumber;}
    
    public String getEmergencyPhone() {return emergencyPhone;}
    public void setEmergencyPhone(String emergencyPhone){this.emergencyPhone = emergencyPhone;}
    
    public String getAddress() {return address;}
    public void setAddress(String address){this.address = address;}
    
    public String getPassword() {return password;}
    public void setPassword(String password){this.password = password;}
    
}

