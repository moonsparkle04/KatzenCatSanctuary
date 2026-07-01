<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.treatmentPlan, model.cat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Katzen Staff - Treatment Plans</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --pink-accent: #f3bfc3; 
            --sage-bg: #e9edc9;
            --text-dark: #2d4628;
            --white: #ffffff;
            --dark-pink:#e47d94;
            --soft-pink:#f3bfc3;
            --bg-light: #fdfdf5;
        }
        
        body { font-family: 'Segoe UI', sans-serif; background-color: var(--bg-light); margin: 0; padding: 20px; color: var(--text-dark); }
        header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .logout-btn { border: 1px solid #ccc; padding: 8px 15px; border-radius: 8px; text-decoration: none; color: #333; }

        nav { background-color: #e9edc9; padding: 10px; border-radius: 50px; display: flex; gap: 10px; margin-bottom: 30px; }
        nav a { text-decoration: none; color: #444; padding: 10px 25px; border-radius: 25px; font-weight: 500; display: flex; align-items: center; gap: 8px; }
        nav a.active { background-color: #ffffff; color: #2d4628; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }

        .container { background: var(--white); border-radius: 15px; padding: 30px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        
        .cards-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 25px; margin-top: 20px; }
        
        .treatment-card { 
            background: #fff; border-radius: 16px; overflow: hidden; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); border: 1px solid #f1f1f1;
            transition: transform 0.2s; cursor: pointer;
        }
        .treatment-card:hover { transform: translateY(-3px); }
        .card-banner-img { width: 100%; height: 180px; object-fit: cover; background: #eee; }
        .card-content { padding: 20px; }
        
        .status-badge { background: #ffebee; color: var(--dark-pink); padding: 4px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600; float: right; }
        
        .add-btn { background-color: white; 
            color: black; 
            border: 2px solid var(--dark-pink); 
            padding: 10px 20px; 
            border-radius: 8px; 
            cursor: pointer; 
            font-weight: none;
            display: flex;
            align-items: center;
            gap: 8px; }
        .action-bar { border-top: 1px solid #f5f5f5; margin-top: 15px; padding-top: 15px; display: flex; justify-content: space-between; gap: 10px; }
        
        .btn-action-edit { width:100%; background:white; color: black; border: 2px solid black; padding:5px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px;}
                        
        .btn-action-delete { width:20%; background:red; color:white; border:none; padding:5px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px; }

        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.4); overflow-y: auto; }
        .modal-content { background-color: #fff; margin: 40px auto; padding: 30px; border-radius: 15px; width: 550px; box-shadow: 0 5px 20px rgba(0,0,0,0.2); position: relative; }
        .modal-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 20px; }
        .close-modal { cursor: pointer; font-size: 1.5rem; color: #888; }

        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 0.95em; margin-bottom: 8px; font-weight: 500; color: #333; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 12px; border: 1.5px solid #eee; border-radius: 10px; box-sizing: border-box; font-family: inherit; outline: none; }
        .form-row { display: flex; gap: 15px; }
        .form-row div { flex: 1; }
        
        .modal-footer { display: flex; gap: 15px; margin-top: 25px; }
        .cancel-btn { flex: 1; padding: 13px; border-radius: 10px; border: 1px solid #ddd; background: white; cursor: pointer; }
        .submit-btn { flex: 1; padding: 13px; border-radius: 10px; border: none; background: #fca5a5; color: white; cursor: pointer; font-weight: 600; }
        
        .details-list-item { margin-bottom: 15px; }
        .details-list-item label { font-size: 0.85rem; color: #777; display: block; margin-bottom: 5px; }
        .details-list-item span { font-size: 1.1rem; color: #111; font-weight: 500; }
    </style>
</head>
<body>
    <header>
        <div>
            <h1>Katzen Cat Sanctuary</h1>
            <small>Welcome, ${username}</small>
        </div>
        <a href="LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

    <nav>
        <a href="${pageContext.request.contextPath}/catProfiles"><i class="fa-solid fa-cat"></i> Cat Profiles</a>
        <a href="${pageContext.request.contextPath}/treatmentPlanServlet" class="active"><i class="fa-solid fa-calendar-check"></i> Treatment Plans</a>
        <a href="${pageContext.request.contextPath}/medicationDispenseServlet"><i class="fa-solid fa-capsules"></i> Medications</a>
        <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fas fa-user-circle"></i> Profile</a>
    </nav>

    <div class="container">
        <header style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 25px;">
            <div>
                <h2 style="color: var(--text-dark); margin: 0;">Treatment Plans</h2>
            </div>
            <button class="add-btn" onclick="openModal()"><i class="fa-solid fa-plus"></i> Add Treatment Plan</button>
        </header>

        <div class="search-container" style="margin-bottom: 25px;">
            <form action="${pageContext.request.contextPath}/treatmentPlanServlet" method="GET" style="display: flex; gap: 10px;">
                <input type="text" name="searchQuery" placeholder="Search by cat name, breed, or condition..." 
                       style="flex: 1; padding: 12px 20px; border: 1.5px solid var(--soft-pink); border-radius: 25px; outline: none;">
                <button type="submit" style="background: var(--dark-pink); border: none; padding: 10px 25px; border-radius: 25px; cursor: pointer; color: white;">
                    <i class="fa-solid fa-magnifying-glass"></i> Search
                </button>
            </form>
        </div>

        <div class="cards-grid">
            <% 
                List<treatmentPlan> plans = (List<treatmentPlan>) request.getAttribute("treatmentPlans");
                if(plans == null || plans.isEmpty()) {
            %>
                <p style="grid-column: 1/-1; text-align: center; color: #888; margin-top: 50px;">No treatment plans found.</p>
            <% 
                } else {
                    for(treatmentPlan plan : plans) {
                        // Sanitize notes field for JS single quote parameter safety strings
                        String jsNotes = (plan.getNotes() != null) ? plan.getNotes().replace("'", "\\'") : "";
                        String jsTreatment = (plan.getTreatmentType() != null) ? plan.getTreatmentType().replace("'", "\\'") : "";
                        String jsCondition = (plan.getCondition() != null) ? plan.getCondition().replace("'", "\\'") : "";
%>
            <div class="treatment-card" onclick="openCatProfileModal('<%= plan.getCatName().replace("'", "\\'") %>', '<%= jsCondition %>', '<%= jsTreatment %>', '<%= plan.getStartDate() %>', '<%= plan.getEndDate() %>', '<%= plan.getStatus() %>', '<%= jsNotes %>', '<%= plan.getCat().getCatImage() %>')">
   
    
    <img src="${pageContext.request.contextPath}/catProfiles?action=viewImage&file=<%= java.net.URLEncoder.encode(plan.getCat().getCatImage(), "UTF-8") %>" class="card-banner-img" alt="<%= plan.getCatName() %>">
    <div class="card-content">
                    <span class="status-badge"><%= plan.getStatus() %></span>
                    <h3 style="margin: 0 0 10px 0; color: #111;"><%= plan.getCatName() %></h3>
                    <p style="margin: 5px 0; font-size: 0.95rem;"><strong>Diagnosis:</strong> <%= plan.getCondition() %></p>
                    <p style="margin: 5px 0; font-size: 0.95rem;"><strong>Treatment:</strong> <%= plan.getTreatmentType() %></p>
                    <p style="margin: 5px 0; font-size: 0.95rem; color: #666;"><strong>Start Date:</strong> <%= plan.getStartDate() %></p>
                    
                    <div class="action-bar" onclick="event.stopPropagation();">
                        <button class="btn-action-edit" onclick="openEditModal('<%= plan.getTreatmentID() %>', '<%= jsCondition %>', '<%= jsTreatment %>', '<%= plan.getStartDate() %>', '<%= plan.getEndDate() %>', '<%= plan.getStatus() %>', '<%= jsNotes %>, '<%= plan.getCat().getCatID() %>')')">
                            <i class="fa-solid fa-pen-to-square"></i> Edit
                        </button>
                        <button class="btn-action-delete" onclick="deletePlan('<%= plan.getTreatmentID() %>')">
                            <i class="fa-solid fa-trash"></i> Delete
                        </button>
                    </div>
                </div>
            </div>
    <% }} %>
    <div id="treatmentModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="modalTitle" style="margin:0">Add Treatment Plan</h3>
                <span class="close-modal" onclick="closeModal()">&times;</span>
            </div>
            <form action="${pageContext.request.contextPath}/treatmentPlanServlet" method="POST" id="modalForm">
                <input type="hidden" name="action" id="formAction" value="add">
                <input type="hidden" name="planId" id="formPlanId" value="">

                <div class="form-group" id="catSelectGroup">
                    <label>Select Cat *</label>
                    <select name="catId" id="formCatId">
                        <option value="">Choose a cat</option>
                        <% 
                            List<cat> catList = (List<cat>) request.getAttribute("inTreatmentCats");
                            if (catList != null && !catList.isEmpty()) {
                                for(cat c : catList) {
                                    String statusText = (c.getCatStatus() != null) ? c.getCatStatus().trim() : "Unknown";
                        %>
                            <option value="<%= c.getCatID() %>">
                                <%= c.getCatName() %> (<%= statusText %>)
                            </option>
                        <% 
                                }
                            } else {
                        %>
                            <option disabled style="color: red;">No cats with eligible/in treatment status found</option>
                        <% 
                            } 
                        %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Diagnosis *</label>
                    <input type="text" name="condition" id="formCondition" placeholder="Enter condition/diagnosis" required>
                </div>
                
                <div class="form-group">
                    <label>Treatment *</label>
                    <textarea name="treatmentType" id="formTreatment" rows="3" placeholder="Describe the treatment..." required></textarea>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Start Date *</label>
                        <input type="date" name="startDate" id="formStartDate" required>
                    </div>
                    <div class="form-group">
                        <label>End Date</label>
                        <input type="date" name="endDate" id="formEndDate">
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Status *</label>
                    <select name="status" id="formStatus" required>
                        <option value="Active">Active</option>
                        <option value="Pending">Pending</option>
                        <option value="Completed">Completed</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Notes</label>
                    <textarea name="notes" id="formNotes" rows="2" placeholder="Additional observations..."></textarea>
                </div>
                
                    <input type="hidden" name="catId" id="formCatId" value="">
                
                    <div class="modal-footer">
                    <button type="button" class="cancel-btn" onclick="closeModal()">Cancel</button>
                    <button type="submit" class="submit-btn">Submit</button>
                </div>
            </form>
        </div>
    </div>

    <div id="cardDetailsModal" class="modal">
        <div class="modal-content">
            <div class="modal-header" style="border:none; padding-bottom: 0; margin-bottom: 10px;">
                <h3 style="margin:0; color: var(--text-dark);"><i class="fa-solid fa-file-medical"></i> Plan Summary</h3>
                <span class="close-modal" onclick="closeCardDetailsModal()">&times;</span>
            </div>
            <div style="padding:0 10px;">
                <div class="details-list-item"><label>Cat Name</label><span id="viewCatName">-</span></div>
                <div class="details-list-item"><label>Diagnosis</label><span id="viewCondition">-</span></div>
                <div class="details-list-item"><label>Treatment</label><span id="viewTreatment">-</span></div>
                <div class="details-list-item"><label>Timeline</label><span id="viewTimeline">-</span></div>
                <div class="details-list-item"><label>Status</label><span id="viewStatus" class="status-badge" style="float:none; display:inline-block;">-</span></div>
                <div class="details-list-item" style="margin-top:20px;"><label>Notes</label><span id="viewNotes">-</span></div>
            </div>
            <div style="margin-top:30px;">
                <button type="button" class="submit-btn" style="width:100%; padding:15px; border-radius:12px; font-size:1rem; background: var(--text-dark);" id="catDetailsTriggerBtn">
                    <i class="fa-solid fa-eye"></i> Cat Detail Button
                </button>
            </div>
        </div>
    </div>

    <div id="catModelModal" class="modal">
        <div class="modal-content" style="border-top: 5px solid var(--dark-pink);">
            <div class="modal-header">
                <h3 style="margin:0"><i class="fa-solid fa-paw"></i> Cat Details Profile</h3>
                <span class="close-modal" onclick="closeCatModelModal()">&times;</span>
            </div>
            <!--<img src="" style="width:100%; border-radius:12px; height:220px; object-fit:cover; margin-bottom:20px;" alt="Cat">-->
            <img id="modalCatImage" src="" style="width:100%; border-radius:12px; height:220px; object-fit:cover; margin-bottom:20px;" alt="Cat">           
            <div style="display:grid; grid-template-columns: 1fr 1fr; gap:15px; padding:0 5px;">
                <div class="details-list-item"><label>Name</label><span id="mCatName">-</span></div>
                <div class="details-list-item"><label>Age</label><span id="mCatAge">-</span></div>
                <div class="details-list-item"><label>Breed</label><span id="mCatBreed">-</span></div>
                <div class="details-list-item"><label>Gender</label><span id="mCatGender">-</span></div>
            </div>
            <div style="padding: 0 5px; margin-top:10px;">
                <div class="details-list-item"><label>Sanctuary Status</label><br><span id="mCatStatus" class="status-badge" style="float:none; display:inline-block; margin-top:5px;">-</span></div>
                <div class="details-list-item" style="margin-top:15px;"><label>Health Condition</label><span id="mCatHealthCondition">-</span></div>
                <div class="details-list-item" style="margin-top:15px;"><label>Behavior</label><span id="mCatBehavior">-</span></div>
                <div class="details-list-item" style="margin-top:15px;"><label>Vaccine Status</label><span id="mCatVaccine">-</span></div>
                <div class="details-list-item" style="margin-top:15px;"><label>Spayed / Neutered</label><span id="mCatSpayed">-</span></div>
            </div>
        </div>
    </div>

    <script>
        // Sanctuary Local client JavaScript map generated safely via Server arrays
       const sanctuaryCatsMap = {};
<% 
    List<cat> allCats = (List<cat>) request.getAttribute("allCats");
    if (allCats != null) {
        for (cat c : allCats) {
%>
sanctuaryCatsMap["<%= c.getCatName().replace("\"", "\\\"").trim() %>"] = {
    id: "<%= c.getCatID() %>",
    name: "<%= c.getCatName().replace("\"", "\\\"") %>",
    age: "<%= c.getCatAge() %>",
    breed: "<%= c.getCatBreed() != null ? c.getCatBreed().replace("\"","\\\\\"") : "" %>",
    gender: "<%= c.getCatGender() != null ? c.getCatGender() : "" %>",
    status: "<%= c.getCatStatus() != null ? c.getCatStatus() : "" %>",
    condition: "<%= c.getHealthCondition() != null ? c.getHealthCondition().replace("\"", "\\\"") : "None" %>",
    behavior: "<%= c.getCatBehavior() != null ? c.getCatBehavior().replace("\"", "\\\"") : "Normal" %>",
    vaccine: "<%= c.getVaccineStatus() %>",
    spayed: "<%= c.getSpayedNeutered() %>",
    // ADD THIS FIELD RIGHT HERE:
    image: "<%= c.getCatImage() != null ? c.getCatImage().replace("\"", "\\\"") : "" %>"
};
<% 
        }
    }
%>
        function openModal() {
            document.getElementById("modalForm").reset();
            document.getElementById("modalTitle").innerText = "Add Treatment Plan";
            document.getElementById("formAction").value = "add";
            document.getElementById("catSelectGroup").style.display = "block";
            document.getElementById("formCatId").required = true;
            document.getElementById("treatmentModal").style.display = "block";
        }
        
        function openEditModal(id, condition, treatment, start, end, status, notes, catId) {
            document.getElementById("modalTitle").innerText = "Edit Treatment Plan";
            document.getElementById("formAction").value = "update";
            document.getElementById("formPlanId").value = id;
            document.getElementById("catSelectGroup").style.display = "none";
            document.getElementById("formCatId").required = false;
            
            document.getElementById("formCondition").value = condition;
            document.getElementById("formTreatment").value = treatment;
            document.getElementById("formStartDate").value = start;
            document.getElementById("formEndDate").value = (end && end !== "null" && end !== "undefined") ? end : "";
            document.getElementById("formStatus").value = status;
            document.getElementById("formNotes").value = (notes && notes !== "null" && notes !== "undefined") ? notes : "";
            document.getElementById("formCatId").value = catId;
            document.getElementById("treatmentModal").style.display = "block";
        }

        function closeModal() { document.getElementById("treatmentModal").style.display = "none"; }

       function openCatProfileModal(catName, condition, treatment, start, end, status, notes, catImage) {
    document.getElementById("viewCatName").innerText = catName;
    document.getElementById("viewCondition").innerText = condition;
    document.getElementById("viewTreatment").innerText = treatment;
    document.getElementById("viewTimeline").innerText = start + " to " + ((end && end !== "null" && end !== "undefined") ? end : "Ongoing");
    document.getElementById("viewStatus").innerText = status;
    document.getElementById("viewNotes").innerText = (notes && notes !== "null" && notes !== "") ? notes : "No notes recorded.";

    // Update the modal image dynamically
    const modalImg = document.getElementById('modalCatImage');
    if (modalImg) {
        if (catImage && !catImage.endsWith('/') && !catImage.includes('null')) {
            modalImg.src = "${pageContext.request.contextPath}/catProfiles?action=viewImage&file=" + encodeURIComponent(catImage);
        } else {
            modalImg.src = '${pageContext.request.contextPath}/images/default-cat.png'; // Path to your fallback/default cat pic
        }
    }

    // Map the Cat Details overview button click explicitly to lookup engine
    document.getElementById("catDetailsTriggerBtn").onclick = function() {
        renderCatModelFromMap(catName);
    };

    document.getElementById("cardDetailsModal").style.display = "block";
}
        function closeCardDetailsModal() { document.getElementById("cardDetailsModal").style.display = "none"; }

        function renderCatModelFromMap(catName) {
            const catData = sanctuaryCatsMap[catName.trim()];
            if (catData) {
                document.getElementById("mCatName").innerText = catData.name;
                document.getElementById("mCatAge").innerText = catData.age + " Years Old";
                document.getElementById("mCatBreed").innerText = catData.breed;
                document.getElementById("mCatGender").innerText = catData.gender;
                document.getElementById("mCatStatus").innerText = catData.status;
                document.getElementById("mCatHealthCondition").innerText = catData.condition;
                document.getElementById("mCatBehavior").innerText = catData.behavior;
                document.getElementById("mCatVaccine").innerText = catData.vaccine;
                document.getElementById("mCatSpayed").innerText = catData.spayed;

                // --- ADDED: Dynamic Image Handler ---
                const imgElement = document.getElementById("mCatImage");
                if (imgElement) {
                    if (catData.image && catData.image.trim() !== "" && catData.image !== "null") {
                        imgElement.src = "${pageContext.request.contextPath}/catProfiles?action=viewImage&file=" + encodeURIComponent(catData.image);
                    } else {
                        // Fallback unsplash placeholder if no image exists
                        imgElement.src = "${pageContext.request.contextPath}/images/default-cat.png";
                    }
                }

                document.getElementById("catModelModal").style.display = "block";
            } else {
                alert("Profile metrics for '" + catName + "' not initialized in local storage map collections.");
            }
        }        
        //function closeCardDetailsModal() { document.getElementById("cardDetailsModal").style.display = "none"; }
        
        function closeCatModelModal() { document.getElementById("catModelModal").style.display = "none"; }

        function deletePlan(planId) {
            if(confirm("Are you sure you want to delete this treatment plan?")) {
                window.location.href = "treatmentPlanServlet?action=delete&id=" + planId;
            }
        }

        window.onclick = function(event) {
            if (event.target == document.getElementById("treatmentModal")) closeModal();
            if (event.target == document.getElementById("cardDetailsModal")) closeCardDetailsModal();
            if (event.target == document.getElementById("catModelModal")) closeCatModelModal();
        }
    </script>
</body>
</html>