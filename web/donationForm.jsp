<%-- 
    Document   : donationForm
    Created on : Jun 1, 2026, 1:52:18 AM
    Author     : user-pc
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Katzen Cat Sanctuary - Donate</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
    
    :root {
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --sage-green: #e9edc9;
            --forest-green: #2d4628;
            --white: #ffffff;
            --text-dark: #4a3b3d;
        }/* Root setup matching the subtle workspace background and uniform screen padding */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f3; /* Soft workspace background color from screen */
        color: #2d4628; /* Dark forest green text */
        margin: 0;
        padding: 24px; /* Generates the consistent uniform gap from screen edges */
        display: flex;
        flex-direction: column;
        gap: 16px; /* Uniform vertical spacing between header, nav, and container */
    }

    /* Outer Container Window frame constraints */
    .list-container,
    .container {
        max-width: 1250px;
        width: 100%;
        margin: 0 auto; /* Centered layout with standard margins handled by body gap */
        padding: 32px; /* Generates wide white internal space before form items */
        background: #ffffff;
        border: 1px solid #e1e8df; /* Subtle card boundary stroke */
        border-radius: 14px;
        box-shadow: 0 4px 14px rgba(0,0,0,0.03);
        box-sizing: border-box;
    }

    /* Header & Logout Layout styling adjustments */
    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 16px 24px;
        background-color: #ffffff;
        border-radius: 12px;
        border: 1px solid #eef2ed;
        box-sizing: border-box;
        width: 100%;
        max-width: 1250px;
        margin: 0 auto;
    }

    .logo-section {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .logout-btn {
        border: 1px solid #ccc;
        padding: 8px 15px;
        border-radius: 8px;
        text-decoration: none;
        color: #333;
        display: flex;
        align-items: center;
        gap: 5px;
    }

    /* Navigation Pill Bar matching top geometry bounds */
    nav {
        background-color: #e9edc9; /* Light sage */
        padding: 10px;
        border-radius: 50px;
        display: flex;
        gap: 10px;
        width: 100%;
        max-width: 1250px;
        margin: 0 auto;
        box-sizing: border-box;
    }

    nav a {
        text-decoration: none;
        color: #444;
        padding: 8px 25px;
        border-radius: 25px;
        font-weight: 500;
    }

    nav a.active {
        background-color: #ffffff;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    /* Grid system layout adjustments */
    .grid-3 {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 20px;
        margin: 15px 0 25px 0;
    }
    .card {
        border: 2px solid #e2e8f0;
        border-radius: 10px;
        padding: 20px;
        cursor: pointer;
        transition: all 0.2s ease;
        background-color: #ffffff;
    }
    .card.green-card.selected { border-color: #2ed573; background-color: #eefdf4; }
    .card.yellow-card.selected { border-color: #ffcc00; background-color: #fffdf0; }
    .card.solid-green.selected { border-color: #81c784; background-color: #a5d6a7; }
    
    .toggle-group {
        display: flex;
        gap: 15px;
        margin: 15px 0;
    }
    .toggle-btn {
        flex: 1;
        padding: 12px;
        border: 1px solid #d1d5db;
        background: white;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 500;
    }
    .toggle-btn.active {
        background-color: var(--soft-pink);
        border-color: none;
    }
    .amount-group {
        display: flex;
        gap: 10px;
        margin-bottom: 15px;
    }
    .amount-btn {
        flex: 1;
        padding: 10px;
        border: 1px solid #e5e7eb;
        background: #fff;
        border-radius: 6px;
        cursor: pointer;
    }
    .amount-btn.active {
        background-color: #1e4620;
        color: white;
    }
    .form-control {
        width: 100%;
        padding: 12px;
        border: 1px solid #e5e7eb;
        border-radius: 6px;
        box-sizing: border-box;
        background-color: #f9fbf7;
        margin-bottom: 15px;
    }
    .row { display: flex; gap: 20px; }
    .col { flex: 1; }
    .impact-box {
        background-color: #f4f9f1;
        border-radius: 8px;
        padding: 20px;
        margin: 25px 0;
    }
    .impact-box ul { padding-left: 20px; color: #4b604c; }
    .impact-box li { margin-bottom: 8px; }
    .submit-btn {
        width: 100%;
        background-color: var(--pink);
        color: black;
        border: none;
        padding: 15px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        cursor: pointer;
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 8px;
    }
    .alert { padding: 12px; border-radius: 6px; margin-bottom: 15px; }
    .alert-success { background-color: #d4edda; color: #155724; }
</style>
</head>
<body>

<header>
    <div>
        <h1 style="margin:0; font-size: 24px;">Katzen Cat Sanctuary</h1>
        <small style="color:#6b7280;">Welcome, ${username}</small>
    </div>
    <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
</header>

        <nav id="mainNav">
            <a href="${pageContext.request.contextPath}/user-homepage.jsp">
                <i class="fa-solid fa-house"></i> Home</a>
            <a href="${pageContext.request.contextPath}/surrenderingServlet">
                <i class="fa-solid fa-flag"></i> Surrender</a>
            <a href="${pageContext.request.contextPath}/adoptionServlet">
                <i class="fa-solid fa-paw"></i> Adopt</a>
            <a href="${pageContext.request.contextPath}/volunteerServlet">
                <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
            <a href="${pageContext.request.contextPath}/donationServlet" class="active">
                <i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
            <a href="${pageContext.request.contextPath}/userProfileServlet"></i> Profile</a>

        </nav>


<div class="container">
    <h3 style="margin: 0 0 8px 0; font-size: 20px;">Make a Donation</h3>
    <p style="color: #666; margin: 0 0 24px 0;">Your support helps us provide food, medical care, and shelter for cats in need</p>

    <% if(session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success"><%= session.getAttribute("successMessage") %></div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <form action="${pageContext.request.contextPath}/donationServlet" method="post" id="donationForm">
        <input type="hidden" name="itemCategory" id="itemCategory" value="Cat Care & Cleaning Supplies">
        <input type="hidden" name="donationFrequency" id="donationFrequency" value="One-time Donation">
        <input type="hidden" name="selectedAmount" id="selectedAmount" value="">

        <label><strong>What would you like to donate? *</strong></label>
        <div class="grid-3">
            <div class="card green-card selected" onclick="selectCategory(this, 'Cat Care & Cleaning Supplies')">
                <strong>📦 Cat Care & Cleaning Supplies</strong>
                <p style="font-size:13px; color:gray; margin:5px 0 0 0;">Food, litter, toys, cleaning supplies</p>
            </div>
            <div class="card yellow-card" onclick="selectCategory(this, 'Medical Supplies')">
                <strong>🩺 Medical Supplies</strong>
                <p style="font-size:13px; color:gray; margin:5px 0 0 0;">Medicine, vaccines, medical equipment</p>
            </div>
            <div class="card solid-green" onclick="selectCategory(this, 'Monetary')">
                <strong>💲 Monetary Donation</strong>
                <p style="font-size:13px; color:gray; margin:5px 0 0 0;">Flexible funds for any sanctuary needs</p>
            </div>
        </div>

        <label><strong>Donation Type</strong></label>
        <div class="toggle-group">
            <button type="button" class="toggle-btn active" onclick="selectFrequency(this, 'One-time Donation')">One-time Donation</button>
            <button type="button" class="toggle-btn" onclick="selectFrequency(this, 'Monthly Donation')">Monthly Donation</button>
        </div>

        <label><strong>Donation Amount (RM)</strong></label>
        <div class="amount-group" style="margin-top:10px;">
            <button type="button" class="amount-btn" onclick="selectAmount(this, '25')">RM25</button>
            <button type="button" class="amount-btn" onclick="selectAmount(this, '50')">RM50</button>
            <button type="button" class="amount-btn" onclick="selectAmount(this, '100')">RM100</button>
            <button type="button" class="amount-btn" onclick="selectAmount(this, '250')">RM250</button>
            <button type="button" class="amount-btn" onclick="selectAmount(this, '500')">RM500</button>
        </div>
        
        <input type="number" class="form-control" name="customAmount" id="customAmount" placeholder="$ Enter custom amount" oninput="clearFixedAmounts()">

        <label><strong>Donation Purpose *</strong></label>
        <select class="form-control">
            <option>General Support</option>
            <option>Medical Fund</option>
            <option>Food Supplies</option>
        </select>

        
        <div class="form-group" style="margin-bottom: 24px;">
            <label style="font-weight: 600; color: #2d4628; display: block; margin-bottom: 8px;">Message (Optional)</label>
            <textarea name="personalMessage" placeholder="Leave a message of support" style="width: 100%; padding: 12px; border: 1px solid #e2e8f0; border-radius: 8px; background-color: #fcfdfc; box-sizing: border-box; min-height: 80px;"></textarea>
        </div>

        <div class="qr-payment-container" style="border: 1px solid #bbf7d0; background-color: #f0fdf4; border-radius: 12px; padding: 24px; text-align: center; margin-top: 16px; margin-bottom: 24px; box-sizing: border-box;">
            <h4 style="margin: 0 0 8px 0; color: #1e4620; font-size: 16px; font-weight: 600;">
                <i class="fa-solid fa-qrcode" style="margin-right: 6px;"></i> Scan to Pay
            </h4>
            <p style="color: #4b604c; font-size: 14px; margin: 0 0 16px 0;">
                Please save or scan the DuitNow QR code below to complete your transfer before submitting.
            </p>

            <img src="${pageContext.request.contextPath}/images/qr-images.jpg" alt="Payment QR Code" style="max-width: 220px; width: 100%; height: auto; border: 4px solid #ffffff; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08);" />
        </div>
        <div class="impact-box">
            <strong>Your Impact</strong>
            <ul>
                <li>RM25 provides food for one cat for a month</li>
                <li>RM50 covers a basic health checkup</li>
                <li>RM100 helps with emergency medical care</li>
                <li>RM250 supports vaccination programs</li>
                <li>RM500+ enables facility improvements</li>
            </ul>
        </div>

        <button type="submit" class="submit-btn"> Complete Donation</button>
    </form>
</div>

<script>
    function selectCategory(element, value) {
        document.querySelectorAll('.card').forEach(c => c.classList.remove('selected'));
        element.classList.add('selected');
        document.getElementById('itemCategory').value = value;
    }

    function selectFrequency(element, value) {
        document.querySelectorAll('.toggle-btn').forEach(b => b.classList.remove('active'));
        element.classList.add('active');
        document.getElementById('donationFrequency').value = value;
    }

    function selectAmount(element, value) {
        document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
        element.classList.add('active');
        document.getElementById('selectedAmount').value = value;
        document.getElementById('customAmount').value = ''; 
    }

    function clearFixedAmounts() {
        document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
        document.getElementById('selectedAmount').value = '';
    }
</script>
</body>
</html>