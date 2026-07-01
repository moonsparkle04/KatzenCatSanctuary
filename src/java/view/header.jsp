<%-- 
    Document   : header.jsp
    Created on : Jan 14, 2026, 4:24:29 AM
    Author     : user-pc
--%>

<header>
    <div class="logo-section">
        <div>
            <h1 style="margin:0">Katzen Cat Sanctuary</h1>
            <small>Welcome, ${sessionScope.fullname}</small>
        </div>
    </div>

    <a href="logoutServlet" class="logout-btn">Logout</a>
</header>

<nav id="mainNav">
    <a href="user-homepage.jsp"
       class="${activePage == 'home' ? 'active' : ''}">
       Home
    </a>

    <a href="surrendering.jsp"
       class="${activePage == 'surrender' ? 'active' : ''}">
       Surrender
    </a>

    <a href="adoption.jsp"
       class="${activePage == 'adopt' ? 'active' : ''}">
        Adopt
    </a>
        
    <a href="volunteering.jsion.jsp">Volunteer</a>
    <a href="donate">Donate</a>
</nav>
