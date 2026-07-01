<%-- 
    Document   : user-homepage
    Created on : Jan 11, 2026, 11:54:25 AM
    Author     : user-pc
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - Katzen Cat Sanctuary</title>
    <link rel="stylesheet" href="style/home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --darkest-pink: #e47d94;
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --sage-green: #e9edc9;
            --forest-green: #2d4628;
            --cream-bg: #fdfdf5;
            --about-yellow: #fefae0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--cream-bg); 
            color: var(--forest-green); 
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 1250px;
            margin: 30px auto;
            background-color: white;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.05);
        }

        /* Header & Logout */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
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
            transition: all 0.2s ease;
        }

        .logout-btn:hover {
            background-color: #f5f5f5;
        }

        /* Navigation Pill Bar */
        nav {
            background-color: var(--sage-green); 
            padding: 10px;
            border-radius: 50px;
            display: flex;
            gap: 10px;
            margin-bottom: 30px;
        }

        nav a {
            text-decoration: none;
            color: #444;
            padding: 8px 25px;
            border-radius: 25px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s ease;
        }

        nav a:hover {
            background-color: rgba(255, 255, 255, 0.5);
        }

        nav a.active {
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        /* Services Grid Layout */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }

        .service-card {
            background: white;
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            transition: transform 0.2s, background-color 0.2s;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .service-card:hover {
            transform: translateY(-3px);
            background-color: #f3f7d5;
        }

        .service-img {
            width: 100%;
            height: 280px;
            border-radius: 12px;
            object-fit: cover;
            margin-bottom: 15px;
        }

        .service-card h3 {
            color: #000000;
            font-size: 1.2rem;
            font-weight: 600;
            margin: 10px 0 5px 0;
        }

        .service-card p {
            color: #666;
            font-size: 0.95rem;
            margin: 0;
            line-height: 1.4;
        }

        /* About Section */
        .about-section {
            background-color: var(--about-yellow); 
            padding: 25px;
            border-radius: 12px;
            margin-top: 20px;
        }
        
        .about-section h4 {
            margin-top: 0;
            margin-bottom: 10px;
            font-size: 1.1rem;
        }
    </style>
</head>
<body>

<div class="container">
    <header>
        <div class="logo-section">
            <h1 style="margin:0">Katzen Cat Sanctuary</h1>
            <small style="display: block; margin-top: 4px; color: #555;">Welcome, ${username}</small>
        </div>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn">
            <i class="fa-solid fa-arrow-right-from-bracket"></i> Logout
        </a>
    </header>

    <nav id="mainNav">
        <a href="${pageContext.request.contextPath}/user-homepage.jsp" class="active">
            <i class="fa-solid fa-house"></i> Home
        </a>
        <a href="${pageContext.request.contextPath}/surrenderingServlet">
            <i class="fa-solid fa-flag"></i> Surrender
        </a>
        <a href="${pageContext.request.contextPath}/adoptionServlet">
            <i class="fa-solid fa-paw"></i> Adopt
        </a>
        <a href="${pageContext.request.contextPath}/volunteerServlet">
            <i class="fa-solid fa-handshake-angle"></i> Volunteer
        </a>
        <a href="${pageContext.request.contextPath}/donationServlet">
            <i class="fa-solid fa-hand-holding-dollar"></i> Donate
        </a>
        <a href="${pageContext.request.contextPath}/userProfileServlet"> 
            <i class="fa-solid fa-user"></i> Profile
        </a>
    </nav>

    <section>
        <h3 style="margin-top: 0;">Welcome to Our Cat Sanctuary</h3>
        <p style="margin-bottom: 25px;">Thank you for caring about our feline friends! Here's what you can do:</p>

        <div class="services-grid">
            <a href="${pageContext.request.contextPath}/surrenderingServlet" class="service-card">
                <img src="${pageContext.request.contextPath}/images/surrendering.jfif" alt="Sleeping Cat" class="service-img">
                <h3>Surrender a Cat</h3>
                <p>We are open to accept special needs cats or old cats, and cats with untreatable diseases (FIV/FIP/FeLV) and disabilities. All applications will strictly be reviewed beforehand.</p>
            </a>
            
            <a href="adoptionServlet" class="service-card">
                <img src="${pageContext.request.contextPath}/images/adoption.jfif" alt="Cat in enclosure" class="service-img">
                <h3>Adopt a Cat</h3>
                <p>Give a cat a forever home and change their life context completely.</p>
            </a>
            
            <a href="volunteerServlet" class="service-card">
                <img src="${pageContext.request.contextPath}/images/volunteering.jfif" alt="Volunteer with cat" class="service-img">
                <h3>Volunteer</h3>
                <p>Help care for our cats by giving them socialization, love, and essential maintenance help.</p>
            </a>
            
            <a href="donationServlet" class="service-card">
                <img src="${pageContext.request.contextPath}/images/donation-kitten.jfif" alt="Cat in enclosure" class="service-img">
                <h3>Make a Donation</h3>
                <p>Support our sanctuary operations and fund treatments for special needs medical care.</p>
            </a>
        </div>
    </section>

    <div class="about-section">
        <h4>About Katzen Cat Sanctuary</h4>
        <p>Katzen Cat Sanctuary is dedicated to providing a safe haven for cats in need. We rescue, rehabilitate, and rehome cats while providing them with the best care possible.</p>
        <p style="margin-bottom: 0;">Whether you're looking to adopt, surrender a cat, volunteer your time, or make a donation, every action helps us continue our mission of caring for these wonderful animals.</p>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/home.js"></script>
</body>
</html>