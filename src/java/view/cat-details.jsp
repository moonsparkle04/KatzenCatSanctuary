<%-- 
    Document   : cat-details
    Created on : Jan 15, 2026, 11:38:17 AM
    Author     : user-pc
--%>

<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>${cat.name}</title>
    <link rel="stylesheet" href="style/cat.css">
</head>
<body>

<div class="container">
    <a href="catProfiles">← Back</a>

    <div class="cat-detail">
        <img src="images/${cat.image}">
        <div>
            <h2>${catt.catName}</h2>
            <p><b>Age:</b> ${catt.catAge}</p>
            <p><b>Breed:</b> ${catt.catBreed}</p>
            <p><b>Gender:</b> ${catt.catGender}</p>
            <p><b>Status:</b> ${catt.catStatus}</p>
            <p><b>Behavior:</b> ${catt.catBehavior}</p>
            <p><b>Vaccination Status:</b> ${catt.vaccineStatus}</p>
            <p><b>Spayed/Neutered Status:</b> ${catt.spayedNeutered}</p>
            <p><b>Phone Number:</b> ${catt.phoneNumber}</p>
        </div>
    </div>
</div>

</body>
</html>

