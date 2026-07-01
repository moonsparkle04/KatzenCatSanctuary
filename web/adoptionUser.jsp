<%@page import="model.user"%>
<%@page import="model.adoption"%>
<%@page import="model.adoptionApplication"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.cat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Katzen Cat Sanctuary - Adoption</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --darkest-pink: #e47d94;
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --primary-green: #a7c957;
            --border-green: #e9edc9;
            --text-dark: #2d4628;
            --white: #ffffff;
            --light-cream: #fdfdf5;
        }

        * { box-sizing: border-box; font-family: "Segoe UI", sans-serif; }

        body {
            margin: 0;
            background-color: var(--light-cream);
            color: var(--text-dark);
            padding: 20px;
        }
        
        html, body {
            height: 100%;
            overflow-y: auto;
        }

        .container {
            max-width: 1250px;
            margin: 30px auto;
            padding: 30px;
            background: var(--white);
            border-radius: 14px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.05);
        }

        header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }

        .logout-btn {
            border: 1px solid #ccc;
            padding: 8px 15px;
            border-radius: 8px;
            text-decoration: none;
            color: #333;
            display: flex;
            align-items: center;
            gap: 5px;
            background: white;
        }

        nav {
            background-color: var(--border-green);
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
        }

        nav a.active {
            background-color: var(--white);
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        /* Grid and Card Styling from Staff Page */
        .grid-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin-top: 20px;
        }

        .card {
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 20px;
            transition: transform 0.2s;
            position: relative;
            background: white;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-3px);
            background-color: #fafdf8;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
        }

        .status-badge {
            float: right;
            background: #047a19;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        /* Modal Styling */
        #detailModal, #applyModal { 
            display:none; position:fixed; top:0; left:0; 
            width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:1000; 
        }

        .modal-content { 
            background:white; 
            width: 600px; 
            margin: 10vh auto; 
            padding: 30px; 
            border-radius: 15px; 
            position: relative;

            max-height: 80vh;
            overflow-y: auto;
        }

        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .full-width { grid-column: span 2; }

        input, select, textarea { 
            width:100%; padding:10px; border:1px solid #ddd; border-radius:8px; background: #fdfdf5;
        }

        .btn-submit { 
            background-color: var(--dark-pink); color: white; border: none; 
            padding: 12px; border-radius: 8px; cursor: pointer; font-weight: bold; width: 100%; margin-top: 20px;
        }

        @media (max-width: 992px) { .grid-container { grid-template-columns: 1fr 1fr; } }
        @media (max-width: 600px) { .grid-container { grid-template-columns: 1fr; } }
    
    /* Ensure the image container has a set height */
.card img {
    width: 100%;       /* Fill the card width */
    height: 200px;     /* Set a fixed height that fits your design */
    object-fit: cover; /* Keeps aspect ratio, crops if necessary */
    border-radius: 8px 8px 0 0; /* Optional: rounds top corners */
    display: block;    /* Removes extra whitespace below image */
}

/* Optional: Add hover effect to the image */
.card:hover img {
    opacity: 0.9;
    transition: opacity 0.3s ease;
}

/* Style for the container when there is no image */
.card .no-image-placeholder {
    width: 100%;
    height: 200px; /* Match your image height */
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: #f3f4f6; /* Light gray background */
    color: #94a3b8; /* Slate-400 */
    border-radius: 8px 8px 0 0;
}
    </style>
</head>
<body>

<div class="container">
    <header>
        <div>
            <h2 style="margin:0">Katzen Cat Sanctuary</h2>
            <small>Welcome back, ${username}</small>
        </div>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </header>

    <nav id="mainNav">
            <a href="${pageContext.request.contextPath}/user-homepage.jsp">
                <i class="fa-solid fa-house"></i> Home</a>
            <a href="${pageContext.request.contextPath}/surrenderingServlet" >
                <i class="fa-solid fa-flag"></i> Surrender</a>
            <a href="${pageContext.request.contextPath}/adoptionServlet" class="active">
                <i class="fa-solid fa-paw"></i> Adopt</a>
            <a href="${pageContext.request.contextPath}/volunteerServlet">
                <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
            <a href="${pageContext.request.contextPath}/donationServlet">
                <i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
                <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fa-solid fa-user"></i> Profile</a>

        </nav>
        
     <h3 style="color: black ; margin-top: 40px;">My Adoption History</h3>
     
     <% if("true".equals(request.getParameter("success"))) { %>
        <div style="background:#d4edda; color:#155724; padding:10px; border-radius:8px; margin-bottom:20px;">
            Action performed successfully!
        </div>
    <% } %>
    
    <div class="grid-container">
    <% 
        List<adoption> myApps = (List<adoption>) request.getAttribute("myApps"); 
        
        if(myApps != null && !myApps.isEmpty()) { 
            for(adoption a : myApps) { 
                String statusColor = "#f39c12"; // Pending
                if("APPROVED".equals(a.getAdoptionStatus())) statusColor = "#2ecc71";
                if("REJECTED".equals(a.getAdoptionStatus())) statusColor = "#e74c3c";

                String safeReason = a.getAdoptionReason().replace("'", "\\'");
                String safeExp = a.getExperience() != null ? a.getExperience().replace("'", "\\'") : "";
                cat catt = a.getCat();
                user u = a.getUser();
    %>
            <div class="card" onclick="openViewAppModal('<%= catt.getCatName() %>', '<%= a.getAdoptionStatus() %>', '<%= a.getLivingSpace() %>', '<%= u.getAddress() %>', '<%= a.getHouseholdComposition() %>', '<%= safeExp %>', '<%= safeReason %>', '<%= u.getPhoneNumber() %>', '<%= catt.getCatImage() %>')">
                <span class="status-badge" style="background: <%= statusColor %>;"><%= a.getAdoptionStatus() %></span>
                
                <% if (catt.getCatImage() != null && !catt.getCatImage().isEmpty()) { %>
                    <img src="${pageContext.request.contextPath}/catProfiles?action=viewImage&file=<%= java.net.URLEncoder.encode(catt.getCatImage(), "UTF-8") %>" alt="Cat" style="width: 100%; height: 200px; object-fit: cover; border-radius: 8px;">
                <% } else { %>
                    <div class="no-image-placeholder">No Image</div>
                <% } %>

                <h4><i class="fa-solid fa-cat"></i> <%= catt.getCatName() %></h4>
                <p><b>Reason:</b> <%= a.getAdoptionReason() %></p>

                <% if("PENDING".equals(a.getAdoptionStatus())) { %>
                    <div style="margin-top: 15px; display: flex; gap: 10px;" onclick="event.stopPropagation();">
                        <button class="btn-submit" style="margin:0; padding: 5px 15px; background: white; color: black; border: 2px solid black;"
                                onclick="openEditModal('<%= a.getAdoptionID() %>', '<%= a.getLivingSpace() %>', '<%= a.getHouseholdComposition() %>', '<%= safeExp %>', '<%= safeReason %>')">
                            <i class="fa-regular fa-pen-to-square"></i> Edit
                        </button>
                        <form action="adoptionServlet" method="POST" onsubmit="return confirm('Cancel this application?');" style="flex:1;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="adoptionID" value="<%= a.getAdoptionID() %>">
                            <button type="submit" class="btn-submit" style="margin:0; padding: 5px 15px; background: #e74c3c; width:100%;">
                                <i class="fa-regular fa-trash-can"></i> Delete
                            </button>
                        </form>
                    </div>
                <% } %>
            </div>
    <% 
            } 
        } 
    %>
</div>
    <div id="editModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:2000;">
        <div class="modal-content">
            <h3 style="color: black;">Edit Adoption Application</h3>
            <form action="${pageContext.request.contextPath}/adoptionServlet" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="adoptionID" id="editAdoptionID">

                <div class="form-grid">
                    <div class="form-group">
                        <label>Living Space</label>
                        <select name="livingSpace" id="editLiving">
                            <option value="Apartment">Apartment</option>
                            <option value="Landed House">Landed House</option>
                        </select>
                    </div>
                    <div class="form-group full-width"><label>Adopt Reason</label><textarea name="adoptionReason" id="editReason" rows="3"></textarea></div>
<!--                    <div class="form-group full-width">
                        <label>Address</label><input type="text" name="address" id="editAddress" required>
                    </div>-->
                    <div class="form-group full-width"><label>Household</label><input type="text" name="householdComposition" id="editHousehold" required></div>
                    <div class="form-group full-width">
                        <label>Other Pets</label>
                        <input type="text" name="otherPets" id="editOtherPets">
                    </div>

                    <div class="form-group full-width">
                        <label>Previous Pets</label>
                        <input type="text" name="previousPets" id="editPreviousPets">
                    </div>
                    <div class="form-group full-width">
                        <label>Experience</label><input type="text" name="experience" id="editExp">
                    </div>
                    
                </div>
                <button type="submit" class="btn-submit">Update Application</button>
                <button type="button" onclick="closeModal('editModal')" style="width:100%; background:none; border:none; cursor:pointer; margin-top:10px;">Cancel</button>
            </form>
        </div>
    </div>
    
    <h3 style="color: black;">Available Cats for Adoption</h3>
    <p style="color: #666;">Find your purr-fect companion today.</p>

    <div class="grid-container">
        <% 
            List<cat> eligibleCats = (List<cat>) request.getAttribute("eligibleCats");
            if (eligibleCats != null && !eligibleCats.isEmpty()) {
                for (cat c : eligibleCats) {
        %>
            <div class="card" 
     onclick="openDetailModal(this)"
     data-id="<%= c.getCatID() %>"
     data-name="<%= c.getCatName() %>"
     data-age="<%= c.getCatAge() %>"
     data-gender="<%= c.getCatGender() %>"
     data-breed="<%= c.getCatBreed() %>"
     data-behavior="<%= c.getCatBehavior() %>"
     data-health="<%= c.getHealthCondition() %>"
     data-vaccine="<%= c.getVaccineStatus() %>">

    <span class="status-badge"><%= c.getCatStatus() %></span>
    
    
    
    <% if (c.getCatImage() != null && !c.getCatImage().isEmpty()) { %>
        <img src="${pageContext.request.contextPath}/catProfiles?action=viewImage&file=<%= java.net.URLEncoder.encode(c.getCatImage(), "UTF-8") %>"
             alt="Cat Image" 
             class="h-full w-full object-cover">
    <% } else { %>
        <div class="no-image-placeholder">No Image</div>
    <% } %>
    
    <h4><%= c.getCatName() %></h4>
    <p><b>Breed:</b> <%= c.getCatBreed() %></p>
    <p><b>Age:</b> <%= c.getCatAge() %> years</p>

</div> <% 
                } // End of for loop
            } else {
        %>
            <div class="full-width">
                <p style="text-align: center; color: #888;">No cats available for adoption at the moment.</p>
            </div>
        <% } %>
    </div>
    
    

    <div id="detailModal">
        <div class="modal-content">
            <h3 id="detName" style="color: var(--darkest-pink); margin-top:0;"></h3>
            <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-bottom: 20px;">
                <p><b>Age:</b> <span id="detAge"></span> yrs</p>
                <p><b>Gender:</b> <span id="detGender"></span></p>
                <p><b>Breed:</b> <span id="detBreed"></span></p>
                <p><b>Vaccinated:</b> <span id="detVac"></span></p>
            </div>
            <p><b>Health Condition:</b> <br><span id="detHealth"></span></p>
            <p><b>Behavior/Personality:</b> <br><span id="detBeh"></span></p>

            <button onclick="openApplyModal()" class="btn-submit">Apply to Adopt</button>
            <button onclick="closeDetailModal('detailModal')" style="width:100%; background:none; border:none; cursor:pointer; margin-top:10px;">Close</button>
        </div>
    </div>

    <div id="applyModal">
        <div class="modal-content">
            <h3 style="color: var(--darkest-pink); margin-top:0;">Adoption Application</h3>
            <form action="${pageContext.request.contextPath}/adoptionServlet" method="POST">
                <input type="hidden" name="action" value="create">
                <input type="hidden" name="catID" id="formCatID">

                <div class="form-grid">

                
                    <div class="form-group">
                        <label>Living Space</label>
                        <select name="livingSpace">
                            <option>Apartment</option>
                            <option>Landed House</option>
                        </select>
                    </div>
                    
                    <div class="form-group full-width">
                        <label>Household Composition</label>
                        <input type="text" name="householdComposition" required>
                    </div>

                    <div class="form-group full-width">
                        <label>Other Pets</label>
                        <input type="text" name="otherPets">
                    </div>

                    <div class="form-group full-width">
                        <label>Previous Pets</label>
                        <input type="text" name="previousPets">
                    </div>

                    <div class="form-group full-width">
                        <label>Experience with Pets</label>
                        <input type="text" name="experience">
                    </div>

                    <div class="form-group full-width">
                        <label>Why do you want to adopt?</label>
                        <textarea name="adoptionReason" rows="3"></textarea>
                    </div>

                </div>

                <button type="submit" class="btn-submit">Submit Application</button>
                <button type="button" onclick="closeModal('applyModal')" style="width:100%; background:none; border:none; cursor:pointer; margin-top:10px;">Close</button>
            </form>
        </div>
    </div>
    
   <div id="viewAppModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:2000;">
        <div class="modal-content">
            <h3 style="color: var(--darkest-pink);">Application Details</h3>
            <img id="viewImage" src="" alt="Cat Image" style="width: 100%; height: 250px; object-fit: cover; border-radius: 8px; margin-bottom: 15px; display: none;">
            <hr>
            
            <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 15px; text-align: left;">
                <p><b>Cat:</b> <span id="viewCatName"></span></p>
                <p><b>Status:</b> <span id="viewStatus"></span></p>
                <p><b>Phone:</b> <span id="viewPhone"></span></p>
                <p><b>Living Space:</b> <span id="viewLiving"></span></p>
                <p class="full-width"><b>Address:</b> <span id="viewAddress"></span></p>
                <p class="full-width"><b>Household:</b> <span id="viewHousehold"></span></p>
                <p class="full-width"><b>Experience:</b> <span id="viewExperience"></span></p>
                <p class="full-width"><b>Reason:</b> <span id="viewReason"></span></p>
            </div>
            <button type="button" onclick="closeModal('viewAppModal')" class="btn-submit">Close</button>
        </div>
    </div>

<script>
    let currentCatID = "";
    let currentCatName = "";

    function openDetailModal(element) {
        currentCatID = element.getAttribute('data-id');
        const name = element.getAttribute('data-name');

        document.getElementById('detName').innerText = "About " + name;
        document.getElementById('detAge').innerText = element.getAttribute('data-age');
        document.getElementById('detGender').innerText = element.getAttribute('data-gender');
        document.getElementById('detBreed').innerText = element.getAttribute('data-breed');
        document.getElementById('detBeh').innerText = element.getAttribute('data-behavior');
        document.getElementById('detHealth').innerText = element.getAttribute('data-health');
        document.getElementById('detVac').innerText = element.getAttribute('data-vaccine');

        document.getElementById('detailModal').style.display = 'block';
    }

    function openApplyModal() {
        document.getElementById('detailModal').style.display = 'none';
        document.getElementById('formCatID').value = currentCatID;
        document.getElementById('applyModal').style.display = 'block';
    }

    function openEditModal(id, living, household, exp, reason) {
        document.getElementById('editAdoptionID').value = id;
        document.getElementById('editLiving').value = living;
        document.getElementById('editHousehold').value = household;
        document.getElementById('editExp').value = exp;
        document.getElementById('editReason').value = reason;
        document.getElementById('editModal').style.display = 'block';
    }

    function openViewAppModal(catName, status, living, address, household, exp, reason, phoneNumber, image) {
        document.getElementById('viewCatName').innerText = catName;
        document.getElementById('viewStatus').innerText = status;
        document.getElementById('viewLiving').innerText = living;
        document.getElementById('viewAddress').innerText = address;
        document.getElementById('viewHousehold').innerText = household;
        document.getElementById('viewExperience').innerText = exp;
        document.getElementById('viewReason').innerText = reason;
        document.getElementById('viewPhone').innerText = phoneNumber;

        const modalImg = document.getElementById('viewImage');
        
        if (image && image !== "null" && image !== "" && image !== "undefined") {
            // Note: Updated path to match your layout environment if needed
            modalImg.src = "${pageContext.request.contextPath}/catProfiles?action=viewImage&file=" + encodeURIComponent(image);
            modalImg.style.display = 'block';
        } else {
            modalImg.style.display = 'none';
        }
        document.getElementById('viewAppModal').style.display = 'block';
    } // <-- FIXED: Added missing closing bracket for openViewAppModal here

    function closeDetailModal() {
        document.getElementById('detailModal').style.display = 'none';
    }

    function closeModal(id) {
        document.getElementById(id).style.display = 'none';
    }
</script>
</body>
</html>