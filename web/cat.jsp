<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.cat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Katzen Sanctuary - Staff</title>
    <link href="https://cdn.jsdelivr.net/npm/froala-editor@latest/css/froala_editor.pkgd.min.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --darkest-pink:#e47d94;
            --dark-pink:#e47d94;
            --pink:#ed9da7;
            --soft-pink:#f3bfc3;
            --light-pink:#f7dadb;
            --light-cream: #f0f7d2;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fdfdf5; 
            color: #2d4628; 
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
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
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
            background: white;
            cursor: pointer;
        }
        nav {
            background-color: #e9edc9; 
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
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .grid-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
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
            background-color: var(--light-cream);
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
            
        .search-container {
            background: white;
            padding: 12px 20px;
            border-radius: 25px;
            margin: 20px auto;
            display: flex;
            max-width: 800px;
            flex: 1;
        }

        .search-form {
            display: flex;
            width: 100%;
            gap: 10px;
        }

        .search-input {
            flex: 1;
            border: 2px solid var(--pink);
            padding: 12px 25px;
            border-radius: 50px;
            outline: none;
        }

        .search-input:focus {
            border-color: var(--dark-pink);
        }

        .search-btn {
            background-color: var(--pink);
            color: white;
            border: none;
            padding: 0 25px;
            border-radius: 50px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .search-btn:hover {
            background-color: var(--darkest-pink);
        }
        
        #modal { 
            display:none; 
            position:fixed; 
            top:0; left:0; 
            width:100%; height:100%; 
            background:rgba(0,0,0,0.5); 
            z-index:1000; 
        }
        .modal-content { 
            background:white; 
            width: 700px; 
            margin: 5vh auto; 
            padding: 30px; 
            border-radius: 15px; 
            max-height: 85vh; 
            overflow-y: auto; 
        }
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr; 
            gap: 15px;
        }
        .form-group { 
            margin-bottom: 5px;
        }
        
        .form-group label { 
            display: block;
            font-size: 0.85em;
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }
        input, select { 
            width:100%; 
            padding:10px; 
            box-sizing: border-box;
            border:1px solid #ddd; 
            border-radius:8px; 
        }
        .full-width { grid-column: span 2; }
        .btn-submit { 
            background-color: var(--dark-pink); 
            color: white; 
            border: none; 
            padding: 12px;
            border-radius: 8px;
            cursor: pointer; 
            font-weight: bold;
            width: 100%;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <header>
        <h2 style="margin:0">Katzen Cat Sanctuary</h2>
        <a href="${pageContext.request.contextPath}/login.jsp" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

    <nav>
        <a href="${pageContext.request.contextPath}/catProfiles" class="active"><i class="fa-solid fa-cat"></i> Cat Profiles</a>
        <a href="${pageContext.request.contextPath}/treatmentPlanServlet"><i class="fa-solid fa-calendar"></i> Treatment Plans</a>
        <a href="${pageContext.request.contextPath}/medicationDispenseServlet"><i class="fa-solid fa-capsules"></i> Medications</a>
        <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fas fa-user-circle"></i> Profile </a>
    </nav>
    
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
                    
        <div class="progress-bar-bg">
              <div class="progress-fill" style="width: <%= percent %>%;"></div>
        </div>
        <p><%= (int)percent %>% of total capacity used </p>
    </div>
    
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; margin-top: 30px;">
        <h3>Cat Profiles</h3>
        <button class="logout-btn" onclick="openCreateModal()" style="background: white; border: 2px solid var(--dark-pink);">+ Register Cat</button>
    </div>
    
    <div class="search-container">
        <form action="${pageContext.request.contextPath}/catProfiles" method="GET" class="search-form">
            <input type="hidden" name="action" value="search">
            <input type="text" name="query" class="search-input" 
                   placeholder="Search by cat name, breed, or ID..." 
                   value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>">
            <button type="submit" class="search-btn">
                <i class="fa-solid fa-magnifying-glass"></i> Search
            </button>
            <% if(request.getParameter("query") != null) { %>
                <a href="${pageContext.request.contextPath}/catProfiles" style="display:flex; align-items:center; text-decoration:none; color:#777; font-size:0.8em; margin-left: 5px;">Clear</a>
            <% } %>
        </form>
    </div>

    <div class="grid-container">
    <%
        List<cat> cats = (List<cat>) request.getAttribute("cats");

        if (cats == null) {
            response.sendRedirect("catProfiles");
            return;
        } 

        if (cats.isEmpty()) {
    %>
    <div style="grid-column: span 3; text-align: center; padding: 50px; color: #888;">
        <i class="fa-solid fa-cat" style="font-size: 48px; margin-bottom: 20px;"></i>
        <p>No cats found in the sanctuary database matching that criteria.</p>
    </div>
    <%
        } else {
            for (cat catt : cats) { 
                // Determine a safe fallback if the image string is null/empty
                String imgFile = (catt.getCatImage() != null && !catt.getCatImage().trim().isEmpty()) ? catt.getCatImage() : "default-cat.png";
    %>
            <div class="card"
                onclick="openDetailModal(
                   '<%= catt.getCatID() %>',
                   '<%= catt.getCatName() %>',
                   '<%= catt.getCatAge() %>',
                   '<%= catt.getCatGender() %>',
                   '<%= catt.getCatBreed() %>',
                   '<%= catt.getCatStatus() %>',
                   '<%= catt.getHealthCondition() %>',
                   '<%= catt.getCatBehavior() %>',
                   '<%= catt.getVaccineStatus() %>',
                   '<%= catt.getSpayedNeutered() %>',
                   '<%= imgFile %>'
                )">

                <span style="float:right; font-size:0.8em; font-weight:bold;
                    color:<%= "eligible".equalsIgnoreCase(catt.getCatStatus()) ? "green" : "orange" %>;">
                    <%= catt.getCatStatus() %>
                </span>
                
                <div style="width:100%; height:150px; background:#f0f0f0; border-radius:8px; overflow:hidden; margin-bottom:10px; display:flex; align-items:center; justify-content:center;">
                    <img src="${pageContext.request.contextPath}/catProfiles?action=viewImage&file=<%= java.net.URLEncoder.encode(imgFile, "UTF-8") %>" 
                         style="width:100%; height:100%; object-fit:cover;" 
                         onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/default-cat.png';" />
                </div>

                <h3 style="margin:0"><%= catt.getCatName() %></h3>
                <p><b>ID:</b> <%= catt.getCatID() %> | <b>Breed:</b> <%= catt.getCatBreed() %></p>
                <p><b>Age:</b> <%= catt.getCatAge() %> yrs | <b>Gender:</b> <%= catt.getCatGender() %></p>

                <div style="margin-top:15px; display:flex; gap:10px;">
                    <button 
                        onclick="event.stopPropagation(); openEditForm(
                            '<%= catt.getCatID() %>',
                            '<%= catt.getCatName() %>',
                            '<%= catt.getCatAge() %>',
                            '<%= catt.getCatGender() %>',
                            '<%= catt.getCatBreed() %>',
                            '<%= catt.getCatStatus() %>',
                            '<%= catt.getHealthCondition() %>',
                            '<%= catt.getCatBehavior() %>',
                            '<%= catt.getVaccineStatus() %>',
                            '<%= catt.getSpayedNeutered() %>',
                            '<%= imgFile %>'
                        )"
                        style="width:100%; background:white; color: black; border: 2px solid black; padding:5px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px;">
                        <i class="fa-regular fa-pen-to-square"></i> Edit
                    </button>
                    
                    <button type="button"
                        onclick="event.stopPropagation(); confirmDelete('<%= catt.getCatID() %>')"
                        style="width:20%; background:red; color:white; border:none; padding:5px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px;">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                </div>
            </div>
    <%
            } 
        } 
    %>
</div>
</div>

<div id="modal">
    <div class="modal-content">
        <h3 id="modalTitle" style="margin-top:0; color: var(--darkest-pink);">Register New Cat Profile</h3>
        <form action="${pageContext.request.contextPath}/catProfiles" method="POST" enctype="multipart/form-data">
            <input type="hidden" name="action" id="formAction" value="create">
            <input type="hidden" name="catID" value="">
            
            <div class="form-grid">
                <div class="form-group">
                    <label>Cat Name</label>
                    <input type="text" name="catName" placeholder="Name" required>
                </div>
                <div class="form-group">
                    <label>Age (Years)</label>
                    <input type="number" name="catAge" placeholder="0" required>
                </div>
                <div class="form-group">
                    <label>Breed</label>
                    <input type="text" name="catBreed" placeholder="e.g. Domestic Shorthair">
                </div>
                <div class="form-group">
                    <label>Gender</label>
                    <select name="catGender">
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select name="catStatus">
                        <option value="eligible">Eligible</option>
                        <option value="in treatment">In Treatment</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Vaccine Status</label>
                    <input type="text" name="vaccineStatus" placeholder="Yes/No">
                </div>
                <div class="form-group">
                    <label>Spayed/Neutered</label>
                    <input type="text" name="spayedNeutered" placeholder="Yes/No">
                </div>
                <div class="form-group full-width">
                    <label>Health Condition</label>
                    <input type="text" name="healthCondition" placeholder="Describe any medical issues">
                </div>
                <div class="form-group full-width">
                    <label>Behavior</label>
                    <input type="text" name="catBehavior" placeholder="e.g. Friendly, shy, aggressive">
                </div>
                <div class="form-group full-width">
                    <label>Past Owner Contact (Phone)</label>
                    <input type="number" name="phoneNumber" placeholder="Digits only" required>
                </div>
                <div class="form-group full-width">
                    <label>Cat Image </label>
                    <input type="file" name="catImage" accept="image/*" required>
                </div>
            </div>
            
            <button type="submit" class="btn-submit">Save Profile</button>
            <button type="button" onclick="closeModal()" style="width:100%; background:none; border:none; color:#777; margin-top:10px; cursor:pointer">Cancel</button>
        </form>
    </div>
</div>

<div id="detailModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:1000;">
    <div class="modal-content">
        <h3 id="detailName" style="color: var(--darkest-pink); margin-top:0;"></h3>

        <img id="detailImage" src="" alt="image"/>
        <p><b>ID:</b> <span id="detailID"></span></p>
        <p><b>Age:</b> <span id="detailAge"></span></p>
        <p><b>Gender:</b> <span id="detailGender"></span></p>
        <p><b>Breed:</b> <span id="detailBreed"></span></p>
        <p><b>Status:</b> <span id="detailStatus"></span></p>

        <hr>

        <p><b>Health Condition:</b> <span id="detailHealth"></span></p>
        <p><b>Behavior:</b> <span id="detailBehavior"></span></p>
        <p><b>Vaccine:</b> <span id="detailVaccine"></span></p>
        <p><b>Spayed/Neutered:</b> <span id="detailSpay"></span></p>
        <p><b>Owner Phone:</b> <span id="detailPhone"></span></p>
        <!--<p><b>Cat Image:</b> <span id="catImage"></span></p>-->


        <button onclick="closeDetailModal()" class="btn-submit">Close</button>
    </div>
</div>

<script>
    function openCreateModal() {
        document.getElementById('modalTitle').innerText = "Register New Cat Profile";
        document.getElementById('formAction').value = "create";
        document.getElementsByName("catID")[0].value = "";
        //document.getElementsByName("catID")[0].readOnly = false; 
        document.getElementById('modal').style.display = 'block';
    }
    
    function closeModal() {
        document.getElementById('modal').style.display = 'none';
    }

    function confirmDelete(id) {
        if(confirm('Are you sure you want to delete Cat ' + id + '?')) {
            location.href = 'catProfiles?action=delete&id=' + id;
        }
    }
    
    function openDetailModal( id, name, age, gender, breed, status, health, behavior, vaccine, spay, catImage) {
        document.getElementById("detailID").innerText = id;
        document.getElementById("detailName").innerText = name;
        document.getElementById("detailAge").innerText = age + " years";
        document.getElementById("detailGender").innerText = gender;
        document.getElementById("detailBreed").innerText = breed;
        document.getElementById("detailStatus").innerText = status;
        document.getElementById("detailHealth").innerText = health;
        document.getElementById("detailBehavior").innerText = behavior;
        document.getElementById("detailVaccine").innerText = vaccine;
        document.getElementById("detailSpay").innerText = spay;
        document.getElementById("detailImage").src = catImage;
        
        if (catImage && catImage !== "null" && catImage !== "") {
        document.getElementById("detailImage").src = "${pageContext.request.contextPath}/catProfiles?action=viewImage&file=" + encodeURIComponent(catImage);
    } else {
        document.getElementById("detailImage").src = "${pageContext.request.contextPath}/images/default-cat.png"; 
    }

    document.getElementById("detailModal").style.display = "block";
}

    function closeDetailModal() {
        document.getElementById("detailModal").style.display = "none";
    }
    
    function openEditForm(id, name, age, gender, breed, status, health, behavior, vaccine, spay, catImage) {
        document.getElementById('modalTitle').innerText = "Edit Cat Profile";
        document.getElementById('formAction').value = "update";
        
        document.getElementsByName("catID")[0].value = id;
        //document.getElementsByName("catID")[0].readOnly = true; 
        document.getElementsByName("catName")[0].value = name;
        document.getElementsByName("catAge")[0].value = age;
        document.getElementsByName("catBreed")[0].value = breed;
        document.getElementsByName("catGender")[0].value = gender;
        document.getElementsByName("catStatus")[0].value = status;
        document.getElementsByName("healthCondition")[0].value = health;
        document.getElementsByName("catBehavior")[0].value = behavior;
        document.getElementsByName("vaccineStatus")[0].value = vaccine;
        document.getElementsByName("spayedNeutered")[0].value = spay;
        //document.getElementsByName("catImage")[0].value = catImage;
        // Replace your old document.getElementById("detailImage") line with this:
        if (catImage && catImage !== "null" && catImage !== "") {
            // This tells the browser to go to: http://localhost:8080/KatzenCatSanctuary/catProfiles?action=viewImage&file=ikan.jpg
            document.getElementById("detailImage").src = "catProfiles?action=viewImage&file=" + encodeURIComponent(catImage);
        } else {
            document.getElementById("detailImage").src = "${pageContext.request.contextPath}/images/default-cat.png"; // fallback placeholder
        }

        //document.getElementsByName("phoneNumber")[0].value = phone;

        document.getElementById('modal').style.display = 'block';
    }
</script>

</body>
</html>