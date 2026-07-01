/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author user-pc
 */

import java.util.Date;

public class treatmentPlan {
    
    private int treatmentID;
    private String catName;
    private String condition;
    private String treatmentType;
    private Date startDate;
    private Date endDate;
    private String notes;
    private String conditionDiagnosed;
    private String status; // e.g., "Active"
    private int catID;
    private cat cat;

    public cat getCat() {
        return cat;
    }

    public void setCat(cat cat) {
        this.cat = cat;
    }
    // Getters and Setters
    public int getTreatmentID() { return treatmentID; }
    public void setTreatmentID(int treatmentID) { this.treatmentID = treatmentID; }
    
    public String getCatName() { return catName; }
    public void setCatName(String catName) { this.catName = catName; }
    
    public String getCondition() { return condition; }
    public void setCondition(String condition) { this.condition = condition; }
    
    public String getTreatmentType() { return treatmentType; }
    public void setTreatmentType(String treatmentType) { this.treatmentType = treatmentType; }
    
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
    
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getConditionDiagnosed() { return conditionDiagnosed; }
    public void setConditionDiagnosed(String conditionDiagnosed) { this.conditionDiagnosed = conditionDiagnosed; }

    public int getCatID() {return catID; }
    public void setCatID(int catID) {this.catID = catID;}
}