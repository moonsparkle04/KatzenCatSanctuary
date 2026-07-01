<%-- 
    Document    : userProfile
    Created on : Mar 3, 2026, 10:05:30 AM
    Author     : user-pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Profile - Katzen Cat Sanctuary</title>
        <link rel="stylesheet" type="text/css" href="style/userProfile.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
         :root {
            --darkest-pink: #e47d94;
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --forest-green: #2d4628;
            --success-green: #2a9d8f;
            --success-bg: #e8f5e9;
            --error-red: #d9383a;
            --error-bg: #ffebee;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-pink);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 40px 20px;
            box-sizing: border-box;
        }

        .profile-card {
            background: white;
            width: 100%;
            max-width: 500px;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
            box-sizing: border-box;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .profile-header i {
            font-size: 60px;
            color: var(--dark-pink);
            margin-bottom: 10px;
        }

        .profile-header h2 {
            color: var(--forest-green);
            margin: 0;
            font-size: 26px;
        }

        /* Status Alert Boxes */
        .status-box {
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: left;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .status-box.success {
            background-color: var(--success-bg);
            border-left: 5px solid var(--success-green);
            color: #1b5e20;
        }
        .status-box.error {
            background-color: var(--error-bg);
            border-left: 5px solid var(--error-red);
            color: #b71c1c;
        }

        /* Styling for Registration Data (Read-Only) */
        .readonly-section {
            background-color: #fdfdf7;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 5px solid var(--pink);
        }

        .info-group {
            margin-bottom: 14px;
        }
        .info-group:last-child {
            margin-bottom: 0;
        }

        .info-group label {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 11px;
            text-transform: uppercase;
            color: var(--dark-pink);
            font-weight: bold;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 15px;
            color: #333;
            font-weight: 500;
        }

        /* Styling for Form Inputs */
        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 8px;
            color: var(--forest-green);
            font-weight: 600;
            font-size: 14px;
            margin-left: 2px;
        }

        .form-group input, .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 12px;
            box-sizing: border-box;
            font-size: 14px;
            font-family: inherit;
            color: #333;
            transition: all 0.3s ease;
        }

        .form-group input:focus, .form-group textarea:focus {
            outline: none;
            border-color: var(--pink);
            box-shadow: 0 0 8px rgba(237, 157, 167, 0.3);
        }

        .save-btn {
            width: 100%;
            background-color: var(--pink);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .save-btn:hover {
            background-color: var(--dark-pink);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(228, 125, 148, 0.2);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #666;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }

        .back-link:hover {
            color: var(--forest-green);
            text-decoration: underline;
        }
        </style>
    </head>
    <body>
        <div class="profile-card">
            <div class="profile-header">
                <i class="fas fa-user-circle"></i>
                <h2>My Profile</h2>
            </div>

            <% if ("success".equals(request.getParameter("status"))) { %>
                <div class="status-box success">
                    <i class="fa-solid fa-circle-check"></i> Profile updated successfully!
                </div>
            <% } else if ("error".equals(request.getParameter("status"))) { %>
                <div class="status-box error">
                    <i class="fa-solid fa-circle-xmark"></i> Failed to save changes. Please try again.
                </div>
            <% } %>

            <div class="readonly-section">
                <div class="info-group">
                    <label><i class="fa-solid fa-address-card"></i> Full Name</label>
                    <div class="info-value">${user.fullname}</div>
                </div>
                <div class="info-group">
                    <label><i class="fa-solid fa-user"></i> Username</label>
                    <div class="info-value">@${user.username}</div>
                </div>
                <div class="info-group">
                    <label><i class="fa-solid fa-envelope"></i> Email Address</label>
                    <div class="info-value">${user.email}</div>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/userProfileServlet" method="POST">
                <div class="form-group">
                    <label for="phoneNumber"><i class="fas fa-phone"></i> Phone Number</label>
                    <input type="tel" id="phoneNumber" name="phoneNumber" value="${user.phoneNumber}" placeholder="e.g. 012-3456789" required>
                </div>

                <div class="form-group">
                    <label for="emergencyPhone"><i class="fas fa-ambulance"></i> Emergency Contact</label>
                    <input type="tel" id="emergencyPhone" name="emergencyPhone" value="${user.emergencyPhone}" placeholder="In case of emergency..." required>
                </div>

                <div class="form-group">
                    <label for="address"><i class="fas fa-home"></i> Home Address</label>
                    <textarea id="address" name="address" rows="3" placeholder="Street, City, Postal Code" required>${user.address}</textarea>
                </div>

                <button type="submit" class="save-btn">Update Profile</button>
            </form>

            <a href="${pageContext.request.contextPath}/login.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>