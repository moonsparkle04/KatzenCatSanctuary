<%-- 
    Document   : managerOverview
    Created on : Jan 16, 2026, 11:52:00 PM
    Author     : user-pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manager Overview - Katzen</title>
        <link rel="stylesheet" href="style/managerOverview.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
            --darkest-pink:#e47d94;
            --dark-pink:#e47d94;
            --pink:#ed9da7;
            --soft-pink:#f3bfc3;
            --light-pink:#f7dadb
        }
        body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #fdfdf5; /* Light cream background */
                color: #2d4628; /* Dark forest green text */
                margin: 0;
                padding: 20px;
            }

            .container {
                max-width: 1250px;
                margin: 30px auto;
                background-color:white;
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
            }

            /* Navigation Pill Bar */
            nav {
                 background-color: #e9edc9;
                 padding: 10px;
                 border-radius: 50px;
                 display: flex;
                 gap: 10px;
                 margin-bottom: 30px;
                 align-items: center;
             }

             /* base tab style */
             nav a {
                 text-decoration: none;
                 color: #444;
                 padding: 10px 25px;
                 border-radius: 25px;
                 font-weight: 500;
                 display: flex;
                 align-items: center;
                 gap: 8px;
                 transition: all 0.25s ease;
             }

             /* hover effect */
             nav a:hover {
                 background-color: rgba(255, 255, 255, 0.6);
             }

             /* ACTIVE TAB (pill style like your screenshot) */
             nav a.active {
                 background-color: #ffffff;
                 box-shadow: 0 2px 6px rgba(0,0,0,0.12);
                 transform: translateY(-1px);
             }

             /* icon alignment consistency */
             nav a i {
                 font-size: 16px;
             }
             
             .summary-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 20px;
                margin-top: 20px;
            }

            .summary-card {
                background: #fff;
                padding: 20px;
                border-radius: 14px;
                box-shadow: 0 4px 14px rgba(0,0,0,0.05);
                text-align: center;
                transition: transform 0.2s ease;
            }

            .summary-card:hover {
                transform: translateY(-3px);
            }
            
            /* badge treatment */
            /* badge styling (important because you're using it) */
            .badge {
                display: inline-block;
                padding: 12px 12px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: 600;
            }

            .status-treatment {
                background: #f7dadb;
                color: #b23a48;
            }

            
            /* Quick action */
            .actions-section {
                margin-top: 30px;
            }

            .actions-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 15px;
            }

            .action-card {
                background: #e9edc9;
                border: none;
                padding: 15px;
                border-radius: 12px;
                cursor: pointer;
                font-weight: 600;
                transition: 0.2s ease;
            }

            .action-card:hover {
                background: #d8dfb0;
                transform: translateY(-2px);
            }

            .capacity-container{
                margin-top: 30px;
                background: white;
                padding: 20px;
                border-radius: 14px;
                box-shadow: 0 4px 14px rgba(0,0,0,0.05);
                text-align: center;
            }
            
            .progress-bar-bg{
                background: #eee;
                border-radius: 20px;
                height: 25px;
                width: 100%;
                margin: 15px 0;
                overflow: hidden;
            }
            
            .progress-fill {
                background: linear-gradient(90deg, var(--soft-pink), var(--darkest-pink));
                height: 100%;
                border-radius: 20px;
                transition: width 0.5s ease-in-out;
                
            }
            
            .capacity-text {
                font-weight: bold;
                font-size: 1.2rem;
                color: #2d4628;
            }
            

        </style>
    </head>
    <body>
        <header>
            <div>
                <h1 style="margin:0">Katzen Cat Sanctuary</h1>
                <small>Welcome, ${username}</small>
            </div>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn">Logout</a>
        </header>

        <nav id="mainNav">
                <a href="${pageContext.request.contextPath}/managerOverview" class="active">
                    <i class="fa-solid fa-chart-pie"></i> Home</a>
                <a href="${pageContext.request.contextPath}/managerSurrenderingServlet" >
                    <i class="fa-solid fa-flag"></i> Surrender</a>
                <a href="${pageContext.request.contextPath}/managerAdoptionServlet">
                    <i class="fa-solid fa-paw"></i> Adopt</a>
                <a href="${pageContext.request.contextPath}/managerVolunteerServlet">
                    <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
                <a href="${pageContext.request.contextPath}/managerDonation">
                    <i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
            <a href="${pageContext.request.contextPath}/userProfileServlet"> 
                <i class ="fas fa-user-circle"></i> Profile </a>
        </nav>

        
        <div class="content-body">
            <div class="summary-grid">
                <div class="summary-card" onclick="location.href='managerOverview?action=surrender'">
                    <h3>Surrender Application</h3>
                    <p>Pending Review</p>
                    <span class="badge status-treatment">
                        ${pendingSurrenderCount != null ? pendingSurrenderCount : 0} New
                    </span>

                </div>
                <div class="summary-card" onclick="location.href='managerOverview?action=adoption'">
                    <h3>Adoption Application</h3>
                    <p>Pending Review</p>
                    <span class="badge status-treatment">
                        ${pendingAdoptionCount != null ? pendingAdoptionCount : 0} New
                    </span>
                </div>
                    
                <div class="summary-card">
                    <h3>Volunteer Application</h3>
                    <p>Pending Review</p>
                    <span class="badge status-treatment">
                        ${pendingVolunteerCount != null ? pendingVolunteerCount : 0} New
                    </span>
                </div>
            </div>
                
                <div class="capacity-container">
                    <h3> Sanctuary Capacity </h3>
                    
                    <%
                        Object currentAttr = request.getAttribute("currentCatCount");
                        Object maxAttr = request.getAttribute("maxCapacity");

                        int current = (currentAttr != null) ? (Integer) currentAttr : 0;
                        int max = (maxAttr != null) ? (Integer) maxAttr : 80;
                        double percent = (max > 0) ? ((double) current / max) * 100 : 0; 
                    %>

                    <div class="capacity-text">
                        <i class="fa-solid fa-cat"></i> <%= current %> / <%= max %> Cats
                    </div>
                    
                    <div class ="progress-bar-bg">
                        <div class="progress-fill" style="width: <%= percent %>%;"></div>
                    </div>
                        <p><%= (int)percent %>% of total capacity used </p>
                </div>

            <!-- <div class="actions-section">
                <h3>Quick Actions</h3>
                <div class="actions-grid">
                    <button class="action-card" onclick="location.href='managerOverview?action=surrender'">
                        Review Surrender Applications
                    </button>
                    <button class="action-card" onclick="location.href='managerOverview?action=adoption'">
                        Review Adoption Applications
                    </button>
                    <button class="action-card">
                        Review Volunteer Applications
                    </button>
                </div>
            </div> -->
        </div>
    </body>
</html>
