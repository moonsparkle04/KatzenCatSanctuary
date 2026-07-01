<%@ page import="java.util.*, model.adoptionApplication" %>

<h2>Your Adoption Applications</h2>

<%
    List<adoptionApplication> apps = (List<adoptionApplication>) request.getAttribute("applications");

    for (adoptionApplication a : apps) {
%>

<div style="border:1px solid #ccc; padding:15px; margin:10px; border-radius:10px;">
    <h3>Cat ID: <%= a.getCatID() %></h3>
    <p>Status: <b><%= a.getAdoptionStatus() %></b></p>
    <p>Living: <%= a.getLivingSpace() %></p>
    <p>Reason: <%= a.getAdoptionReason() %></p>

    <form action="adoptionServlet" method="POST">
        <input type="hidden" name="adoptionID" value="<%= a.getAdoptionID() %>">
        <button name="action" value="delete">Delete</button>
        <button name="action" value="edit">Edit</button>
    </form>
</div>

<% } %>