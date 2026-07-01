<%-- 
    Document   : cat-profiles
    Created on : Jan 15, 2026, 12:19:19 PM
    Author     : user-pc
--%>
<%
    request.setAttribute("activePage", "surrender");
%>

<jsp:include page="header.jsp" />
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Cat Profiles</title>
    <link rel="stylesheet" href="style/cat.css">
</head>
<body>

<div class="container">
    <h2>Our Cats</h2>

    <div class="cat-grid">
        <c:forEach var="cat" items="${cats}">
            <div class="cat-card">
                <img src="images/${cat.image}" alt="${cat.name}">
                <h3>${cat.name}</h3>
                <p>Age: ${cat.age}</p>
                <p>Status: <span class="status">${cat.status}</span></p>
                <a href="catDetails?id=${cat.catID}" class="btn">View Profile</a>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
