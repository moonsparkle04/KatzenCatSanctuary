<%-- 
    Document   : adoption
    Created on : Jan 14, 2026, 4:36:24 AM
    Author     : user-pc
--%>
<%
    request.setAttribute("activePage", "surrender");
%>

<jsp:include page="header.jsp" />

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Katzen Cat Sanctuary</title>
    <link rel="stylesheet" href="style/adoption.css">
</head>
<body>
    <div class="container">
        <h3>Select a Cat to Adopt</h3>
        <p>Choose from our available cats looking for their forever home</p>

        <div class="cat-selection">
            <div class="cat-card" onclick="selectCat('Whiskers')">
                <strong>Whiskers</strong> <br> Persian
                <p>Age: 3 years</p>
                <p>Friendly and loves to play. Great with children.</p>
            </div>
            <div class="cat-card" onclick="selectCat('Luna')">
                <strong>Luna</strong> <br> Siamese
                <p>Age: 2 years</p>
                <p>Calm and affectionate. Prefers quiet environments.</p>
            </div>
        </div>

        <form action="AdoptionServlet" method="POST" id="adoptionForm">
            <input type="hidden" name="selectedCat" id="selectedCat">
            
            <h3>Adoption Application</h3>
            <p>Please provide information about yourself and your home environment</p>

            <h4>Personal Information</h4>
            <div class="form-group-row">
                <div>
                    <label>Full Name *</label>
                    <input type="text" name="fullName" required>
                </div>
                <div>
                    <label>Email Address *</label>
                    <input type="email" name="email" required>
                </div>
            </div>

            <div class="form-group-row">
                <div>
                    <label>Phone Number *</label>
                    <input type="tel" name="phone" required>
                </div>
                <div>
                    <label>Occupation *</label>
                    <input type="text" name="occupation" required>
                </div>
            </div>

            <label>Home Address *</label>
            <input type="text" name="address" style="margin-bottom:20px" required>

            <h4>Home Environment</h4>
            <div class="form-group-row">
                <div>
                    <label>Type of Home *</label>
                    <select name="homeType">
                        <option value="House">House</option>
                        <option value="Apartment">Apartment</option>
                    </select>
                </div>
                <div>
                    <label>Do you have other pets? *</label>
                    <select name="hasPets">
                        <option value="No">No</option>
                        <option value="Yes">Yes</option>
                    </select>
                </div>
            </div>

            <label>Previous Pet Experience</label>
            <textarea name="experience" placeholder="Tell us about your experience with cats or other pets" rows="3"></textarea>

            <label>Why do you want to adopt? *</label>
            <textarea name="reason" placeholder="Tell us why you want to adopt and what you can offer" rows="3" required></textarea>

            <button type="submit" class="submit-btn">Submit Adoption Application</button>
        </form>
    </div>

    <script src="js/validation.js"></script>
</body>
</html>
