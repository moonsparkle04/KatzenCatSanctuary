package model;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author user
 * 
 */

public class cat {
    // Change this from int to String
    private int catID; 
    private String catName;
    private int catAge;
    private String catGender;
    private String catStatus;
    private String healthCondition;
    private String catBehavior;
    private String vaccineStatus;
    private String spayedNeutered;
    private String catBreed;
    private String catImage;
    // Update getters and setters to handle String values
    public int getCatID(){ return catID; }
    public void setCatID(int catID){ this.catID = catID; }
    
    public String getCatName(){return catName;}
    public void setCatName(String catName){this.catName = catName;}
    
    public int getCatAge(){return catAge;}
    public void setCatAge(int catAge){this.catAge = catAge;}
    
    public String getCatGender(){return catGender;}
    public void setCatGender(String catGender){this.catGender = catGender;}
    
    public String getCatBreed(){return catBreed;}
    public void setCatBreed(String catBreed){this.catBreed = catBreed;}
    
    public String getCatStatus(){return catStatus;}
    public void setCatStatus(String catStatus){this.catStatus = catStatus;}
    
    public String getHealthCondition(){return healthCondition;}
    public void setHealthCondition(String healthCondition){this.healthCondition = healthCondition;}
    
    public String getCatBehavior(){return catBehavior;}
    public void setCatBehavior(String catBehavior){this.catBehavior = catBehavior;}
    
    public String getVaccineStatus(){return vaccineStatus;}
    public void setVaccineStatus(String vaccineStatus){this.vaccineStatus = vaccineStatus;}
    
    public String getSpayedNeutered(){return spayedNeutered;}
    public void setSpayedNeutered(String spayedNeutered){this.spayedNeutered = spayedNeutered;}

    public String getCatImage() {
        return catImage;
    }

    public void setCatImage(String catImage) {
        this.catImage = catImage;
    }
    
    
    
    
}