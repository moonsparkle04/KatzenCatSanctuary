<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Katzen Cat Sanctuary</title>
    <link rel="stylesheet" type="text/css" href="style/login.css">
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
            background-color: var(--light-pink);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
            margin: 0;
            box-sizing: border-box;
            padding: 40px 0;
            margin: 0;
        }
        .login-card {
            background: white;
            padding: 50px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            width: 80%;
            max-width: 400px;
            text-align: center;
            margin-top: 10px;
            min-height: 80hv;
            padding-top: 10px;
            
            gap: 10px;
            
        }

        .logo {
            width: 0px;                  
            height: 0px;                 
            max-width: 150px;             
            object-fit: contain;          
            display: center;               
            margin-top: 100px; 
            margin-bottom: 50px;

            /* THE TRICK: Makes light/pink backgrounds transparent, leaving only the artwork */
            mix-blend-mode: multiply;
        }
        h2 { color: black; margin-bottom: 5px; }
        p { color: #777; font-size: 0.9em; margin-bottom: 25px; }

        .form-group {
            text-align: left;
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-size: 0.85em;
            font-weight: 600;
            margin-bottom: 5px;
            color: #333;
        }

        input, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #fff5f0;
            border-radius: 10px;
            background-color: #fffaf8;
            box-sizing: border-box;
            font-size: 14px;

        }

        input:focus {
            outline: none;
            border-color: #ffb7d5;
        }

        .btn-signin {
            width: 100%;
            background-color: var(--pink);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-weight: bold;
            font-size: 1em;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.3s;
        }

        .footer-links {
            margin-top: 20px;
            font-size: 0.85em;
            color: #666;
        }

        .footer-links a {
            color: var(--dark-pink);
            text-decoration: none;
        }
    </style>
    
</head>
<body>

<div class="login-card">
    <div class="logo">
        <img src="${pageContext.request.contextPath}/images/katzen.png" width="200" alt="Katzen Logo">
    </div>
    <h2>Katzen Cat Sanctuary</h2>
    <p>Welcome! Please sign in to continue</p>
    
     <!-- Error message -->
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="${pageContext.request.contextPath}/loginServlet" method="POST" >
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="your.email@example.com" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter your password" required>
        </div>

        <div class="form-group">
            <label>Login As</label>
            <select name="role">
                <option value="User(Public)">User (Public)</option>
                <option value="Sanctuary Staff">Sanctuary Staff</option>
                <option value="Sanctuary Manager">Sanctuary Manager</option>
            </select>
        </div>

        <button type="submit" class="btn-signin">Sign In</button>
    </form>

    <div class="footer-links">
        Don't have an account? <a href="register.jsp">Register here</a>
    </div>
</div>

<script src="js/login.js"></script>
</body>
</html>