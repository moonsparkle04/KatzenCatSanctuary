<%-- 
    Document   : register
    Created on : Jan 11, 2026
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Katzen Cat Sanctuary</title>
    <link rel="stylesheet" href="style/register.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --darkest-pink: #e47d94;
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --forest-green: #2d4628;
            --cream-bg: #fdfdf5;
            --success-green: #2a9d8f;
            --success-bg: #e8f5e9;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-pink); 
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 40px 20px; 
            box-sizing: border-box;
        }

        /* Container Card */
        .register-container {
            background-color: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 450px;
            text-align: center;
            box-sizing: border-box;
        }

        /* Typography */
        h2 {
            color: var(--darkest-pink);
            margin-top: 0;
            margin-bottom: 8px;
            font-size: 26px;
        }

        .subtitle {
            color: #666; 
            font-size: 14px;
            margin-bottom: 30px;
            margin-top: 0;
        }

        /* Success Card Styling */
        .success-box {
            background-color: var(--success-bg);
            border-left: 5px solid var(--success-green);
            color: #1b5e20;
            padding: 15px;
            border-radius: 8px;
            text-align: left;
            margin-bottom: 25px;
            font-size: 14px;
            line-height: 1.5;
        }
        
        .success-box i {
            color: var(--success-green);
            margin-right: 6px;
            font-size: 16px;
        }

        /* Form Layout */
        .form-group { 
            text-align: left; 
            margin-bottom: 20px; 
        }

        label {
            display: flex;
            align-items: center;
            gap: 6px;
            font-weight: 600;
            color: var(--forest-green);
            margin-bottom: 8px;
            margin-left: 4px;
            font-size: 14px;
        }

        /* Inputs and Select Dropdown */
        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"],
        select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 12px;
            background-color: #fff;
            box-sizing: border-box; 
            font-size: 14px;
            color: #333;
            font-family: inherit;
            transition: all 0.3s ease;
        }

        input:focus, select:focus {
            outline: none;
            border-color: var(--pink);
            box-shadow: 0 0 8px rgba(237, 157, 167, 0.3);
        }

        /* The Submit Button */
        button[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: var(--pink); 
            color: white;
            border: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 15px;
        }

        button[type="submit"]:hover {
            background-color: var(--dark-pink);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(228, 125, 148, 0.2);
        }

        .error-text {
            color: #d9383a;
            margin-top: 15px;
            margin-bottom: 0;
            font-size: 14px;
            font-weight: 500;
        }

        .footer-links {
            margin-top: 25px;
            font-size: 14px;
            color: #666;
            border-top: 1px solid #eee;
            padding-top: 20px;
        }

        .footer-links a {
            color: var(--dark-pink);
            text-decoration: none;
            font-weight: 600;
        }
        
        .footer-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="register-container">
        <h2>Create Account</h2>
        <p class="subtitle">Join Katzen Cat Sanctuary today</p>

        <% if (request.getAttribute("successMessage") != null && !((String)request.getAttribute("successMessage")).isEmpty()) { %>
            <div class="success-box">
                <p style="margin: 0; font-weight: 600;"><i class="fa-solid fa-circle-check"></i> Registration Successful!</p>
                <p style="margin: 5px 0 0 22px; color: #2e7d32; font-size: 13px;">
                    <%= request.getAttribute("successMessage") %> <a href="login.jsp" style="color: var(--dark-pink); font-weight: 600; text-decoration: none;">Login here</a>.
                </p>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/registerServlet" method="post">
            <div class="form-group">
                <label for="fullname"><i class="fa-solid fa-address-card"></i> Full Name</label>
                <input type="text" id="fullname" name="fullname" placeholder="e.g. Jane Doe" required>
            </div>

            <div class="form-group">
                <label for="email"><i class="fa-solid fa-envelope"></i> Email Address</label>
                <input type="email" id="email" name="email" placeholder="name@example.com" required>
            </div>

            <div class="form-group">
                <label for="username"><i class="fa-solid fa-user"></i> Username</label>
                <input type="text" id="username" name="username" placeholder="Choose a username" required>
            </div>

            <div class="form-group">
                <label for="password"><i class="fa-solid fa-lock"></i> Password</label>
                <input type="password" id="password" name="password" placeholder="Create a password" required>
            </div>

            <div class="form-group">
                <label for="confirmPassword"><i class="fa-solid fa-shield-cat"></i> Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Repeat your password" required>
            </div>

            <div class="form-group">
                <label for="role"><i class="fa-solid fa-users"></i> Account Role</label>
                <select id="role" name="role" required>
                    <option value="" disabled selected>Select your role</option>
                    <option value="User(Public)">User (Public)</option>
                    <option value="Sanctuary Staff">Sanctuary Staff</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="phoneNumber"><i class="fa-solid fa-phone"></i> Phone Number</label>
                <input type="tel" id="phoneNumber" name="phoneNumber" placeholder="e.g. 012-3456789" required>
            </div>
            
            <div class="form-group">
                <label for="emergencyPhone"><i class="fa-solid fa-kit-medical"></i> Emergency Contact</label>
                <input type="tel" id="emergencyPhone" name="emergencyPhone" placeholder="Backup contact number" required>
            </div>
            
            <div class="form-group">
                <label for="address"><i class="fa-solid fa-house-chimney"></i> Current Address</label>
                <input type="text" id="address" name="address" placeholder="Street, City, Postal Code" required>
            </div>

            <button type="submit">Register</button>
        </form>

        <% if (request.getAttribute("error") != null && !((String)request.getAttribute("error")).isEmpty()) { %>
            <p class="error-text"><i class="fa-solid fa-triangle-exclamation"></i> <%= request.getAttribute("error") %></p>
        <% } %>

        <div class="footer-links">
            Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        </div>
    </div>

</body>
</html>