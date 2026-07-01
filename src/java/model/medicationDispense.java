/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;

public class medicationDispense {
    private int dispenseID;
    //private String catName;
    private String medicationName;
    private String dosage;
    //private String frequency;
    //private Date startDate;
    //private Date endDate;
    //private String status; // Pending or Dispensed
    //private Date lastDispensed;
    private String dispenseTime;
    private String medicationNotes;

    public String getMedicationNotes() {
        return medicationNotes;
    }

    public void setMedicationNotes(String medicationNotes) {
        this.medicationNotes = medicationNotes;
    }

    public String getDispenseTime() {
        return dispenseTime;
    }

    public void setDispenseTime(String dispenseTime) {
        this.dispenseTime = dispenseTime;
    }

    public String getDispenseChecked() {
        return dispenseChecked;
    }

    public void setDispenseChecked(String dispenseChecked) {
        this.dispenseChecked = dispenseChecked;
    }

    public treatmentPlan getTreatmentPlan() {
        return treatmentPlan;
    }

    public void setTreatmentPlan(treatmentPlan treatmentPlan) {
        this.treatmentPlan = treatmentPlan;
    }
    private String dispenseChecked;
    private cat cat;
    private treatmentPlan treatmentPlan;

    public cat getCat() {
        return cat;
    }

    public void setCat(cat cat) {
        this.cat = cat;
    }
    // Getters and Setters
    public int getDispenseID() { return dispenseID; }
    public void setDispenseID(int dispenseID) { this.dispenseID= dispenseID; }
    
    //public String getCatName() { return catName; }
    //public void setCatName(String catName) { this.catName = catName; }
    
    public String getMedicationName() { return medicationName; }
    public void setMedicationName(String medicationName) { this.medicationName = medicationName; }
    
    public String getDosage() { return dosage; }
    public void setDosage(String dosage) { this.dosage = dosage; }
    
    //public String getFrequency() { return frequency; }
    //public void setFrequency(String frequency) { this.frequency = frequency; }
    
    //public Date getStartDate() { return startDate; }
    //public void setStartDate(Date startDate) { this.startDate = startDate; }
    
    //public Date getEndDate() { return endDate; }
    //public void setEndDate(Date endDate) { this.endDate = endDate; }
    
    //public String getStatus() { return status; }
    //public void setStatus(String status) { this.status = status; }
    
    //public Date getLastDispensed() { return lastDispensed; }
    //public void setLastDispensed(Date lastDispensed) { this.lastDispensed = lastDispensed; }
}