/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author user-pc
 */
public class adoptionApplication {
    private int adoptionID;
    private int catID;
    private String catName;
    private String livingSpace;
    private String adoptionReason;
    private String address;
    private String householdComposition;
    private String otherPets;
    private String previousPets;
    private String adoptionStatus;
    private int userID;
    private String experience;
    private cat cat;
    private user user;
    
    public int getAdoptionID(){return adoptionID;}
    public void setAdoptionID(int adoptionID){this.adoptionID = adoptionID;}
    
    public int getCatID() { return catID;}
    public void setCatID(int catID) {this.catID = catID;}
    
    public String getCatName() {return catName;}
    public void setCatName(String catName){this.catName = catName;}
    
    public String getLivingSpace(){return livingSpace;}
    public void setLivingSpace(String livingSpace) {this.livingSpace = livingSpace;}
    
    public String getAdoptionReason(){return adoptionReason;}
    public void setAdoptionReason(String adoptionReason){this.adoptionReason = adoptionReason;}
    
    public String getAddress() {return address;}
    public void setAddress(String address) {this.address = address;}
    
    public String getHouseholdComposition(){ return householdComposition;}
    public void setHouseholdComposition(String householdComposition){this.householdComposition = householdComposition;}
    
    public String getOtherPets() {return otherPets;}
    public void setOtherPets(String otherPets){this.otherPets = otherPets;}
    
    public String getPreviousPets() {return previousPets;}
    public void setPreviousPets(String previousPets) {this.previousPets = previousPets;}
    
    public String getAdoptionStatus() {return adoptionStatus;}
    public void setAdoptionStatus(String adoptionStatus){this.adoptionStatus = adoptionStatus;}
    
    public int getUserID(){return userID;}
    public void setUserID(int userID){this.userID = userID;}
    
    public String getExperience(){return experience;}
    public void setExperience(String experience){this.experience = experience;}
    
    public cat getCat(){
        return cat;
    }
    
    public void setCat(cat cat){
        this.cat = cat;
    }
    
    public user getUser(){
        return user;
    }
    
    public void setUser(user user){
        this.user = user;
    }

}

