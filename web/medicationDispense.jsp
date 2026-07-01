<%@page import="model.medicationDispense"%>
<%@page import="model.*"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <title>Katzen Sanctuary - Medications</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root {
            --soft-pink: #FFF0F5;
            --blush: #FFB6C1;
            --dark-pink: #D87093;
            --sage-nav: #e9edc9;
            --text-gray: #555;
            --text-dark: #2d4628;
            --accent-orange: #ff5722;
        }

        body { 
            font-family: 'Segoe UI', sans-serif; 
            background-color: #fdfdf5; 
            margin: 0; 
            padding: 20px; 
            color: var(--text-dark); 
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
        }

        nav { 
            background-color: var(--sage-nav); 
            padding: 10px; 
            border-radius: 50px; 
            display: flex; 
            gap: 10px; 
            margin-bottom: 30px; 
        }
        
        nav a { 
            text-decoration: none; 
            color: #444; 
            padding: 10px 25px; 
            border-radius: 25px; 
            font-weight: 500; 
            transition: all 0.3s ease; 
            display: flex; 
            align-items: center; 
            gap: 8px; 
        }
        
        nav a:hover { 
            background-color: rgba(255, 255, 255, 0.5); 
        }
        
        nav a.active { 
            background-color: #ffffff; 
            color: #2d4628; 
            box-shadow: 0 2px 8px rgba(0,0,0,0.1); 
        }

        .container { 
            padding: 0 40px 30px 40px; 
        }
        
        .main-card { 
            border: 1px solid #eee; 
            border-radius: 15px; 
            padding: 25px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); 
            background: white; 
        }
        
        .card-header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 20px; 
        }
        
        .add-btn { 
            background-color: white; 
            color: black; 
            border: 2px solid var(--dark-pink); 
            padding: 10px 20px; 
            border-radius: 8px; 
            cursor: pointer; 
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s ease;
        }
        
        .add-btn:hover {
            background-color: var(--soft-pink);
            color: var(--dark-pink);
        }

        .med-item { 
            border: 2px solid #fce4ec; 
            border-radius: 12px; 
            padding: 20px; 
            margin-bottom: 20px; 
            position: relative; 
            background: #fff; 
        }
        
        .status-badge { 
            position: absolute; 
            right: 20px; 
            top: 20px; 
            padding: 5px 12px; 
            border-radius: 20px; 
            font-size: 0.8em; 
            text-transform: uppercase; 
            font-weight: 600;
        }
        
        .pending { background: #fff9c4; color: #827717; }
        .dispensed { background: #c8e6c9; color: #2e7d32; }

        .info-grid { 
            background-color: var(--soft-pink); 
            border-radius: 10px; 
            padding: 20px; 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 15px; 
            margin-top: 15px; 
        }
        
        .label { 
            font-size: 0.85em; 
            color: #777; 
        }
        
        .value { 
            color: var(--text-gray); 
            font-weight: 500; 
        }

        .dispense-btn { 
            width: 100%; 
            background: #a5d6a7; 
            color: #1e5221; 
            border: none; 
            padding: 12px; 
            border-radius: 8px; 
            margin-top: 15px; 
            cursor: pointer; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            gap: 10px; 
            font-weight: bold; 
            transition: background 0.2s; 
        }
        
        .dispense-btn:hover { 
            background: #81c784; 
        }
        
        .action-row { 
            display: flex; 
            gap: 10px; 
            margin-top: 15px; 
            justify-content: flex-end;
            align-items: center;
        }
        
        .edit-btn { 
            background: white; 
            color: black; 
            border: 2px solid black; 
            padding: 6px 100px; 
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 600; 
            cursor: pointer; 
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: background 0.2s;
        }
        
        .edit-btn:hover {
            background: #eee;
        }
        
        .delete-btn { 
            background: red; 
            color: black; 
            border: none; 
            padding: 9px 100px; 
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 600; 
            cursor: pointer; 
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: background 0.2s;
        }
        
        .delete-btn:hover {
            background: #ffcdd2;
        }

        .modal { 
            display: none; 
            position: fixed; 
            z-index: 1000; 
            left: 0; 
            top: 0; 
            width: 100%; 
            height: 100%; 
            background-color: rgba(0,0,0,0.4); 
            overflow-y: auto; 
        }
        
        .modal-content { 
            background-color: #fff; 
            margin: 50px auto; 
            padding: 30px; 
            border-radius: 15px; 
            width: 500px; 
            box-shadow: 0 5px 20px rgba(0,0,0,0.2); 
            position: relative; 
        }        
        
        .form-group { 
            margin-bottom: 15px; 
        }
        
        .form-group label { 
            display: block; 
            font-size: 0.9em; 
            margin-bottom: 5px; 
            font-weight: 500; 
        }
        
        .form-group input, .form-group select, .form-group textarea { 
            width: 100%; 
            padding: 10px; 
            border: 1px solid #ddd; 
            border-radius: 8px; 
            box-sizing: border-box; 
        }
        
        .form-row { 
            display: flex; 
            gap: 15px; 
        }
        
        .form-row div { 
            flex: 1; 
        }
        
        .modal-footer { 
            display: flex; 
            gap: 10px; 
            margin-top: 20px; 
        }
        
        .cancel-btn { 
            flex: 1; 
            padding: 12px; 
            border-radius: 8px; 
            border: 1px solid #ddd; 
            background: white; 
            cursor: pointer; 
        }
        
        .submit-btn { 
            flex: 1; 
            padding: 12px; 
            border-radius: 8px; 
            border: none; 
            background: var(--dark-pink); 
            color: white; 
            cursor: pointer; 
            font-weight: bold;
        }
        
        .submit-btn.update-accent {
            background-color: #2d4628;
        }
    </style>
</head>
<body>
    <header>
        <div>
            <h1>Katzen Cat Sanctuary</h1>
            <small>Welcome, ${username}</small>
        </div>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

    <nav>
        <a href="${pageContext.request.contextPath}/catProfiles"><i class="fa-solid fa-cat"></i> Cat Profiles</a>
        <a href="${pageContext.request.contextPath}/treatmentPlanServlet"><i class="fa-solid fa-calendar-check"></i> Treatment Plans</a>
        <a href="${pageContext.request.contextPath}/medicationDispenseServlet" class="active"><i class="fa-solid fa-capsules"></i> Medications</a>
        <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fas fa-user-circle"></i> Profile</a>
    </nav>

    <div class="container">
        <div class="main-card">
            <div class="card-header">
                <div>
                    <h3 style="margin:0">Medication Management</h3>
                    <p style="margin:5px 0; color:#888;">Track and dispense medications for cats</p>
                </div>
                <button class="add-btn" onclick="openModal()">+ Add Medication</button>
            </div>

            <% 
                List<medicationDispense> meds = (List<medicationDispense>) request.getAttribute("medList");
                if (meds != null && !meds.isEmpty()) {
                    for(medicationDispense m : meds) {
                        String status = (m.getTreatmentPlan() != null && m.getTreatmentPlan().getStatus() != null) 
                                        ? m.getTreatmentPlan().getStatus().trim() 
                                        : "Unknown";
                        int currentCatID = m.getCat() != null ? m.getCat().getCatID() : 0;
            %>
            <div class="med-item">
                <span style=" color:red; font-weight: bold;" class="status-badge <%= status.toLowerCase() %>"><%= status %></span>
                <div style="font-weight: bold; margin-bottom: 5px; font-size: 1.1em;"><i class="fa-solid fa-cat" style="color:var(--dark-pink)"></i> <%= m.getCat() != null ? m.getCat().getCatName() : "Unknown Cat" %></div>
                
                <div class="info-grid">
                    <div>
                        <div class="label">Medication Name:</div>
                        <div class="value"><%= m.getMedicationName() %></div>
                    </div>

                    <div>
                        <div class="label">Dosage:</div>
                        <div class="value"><%= m.getDosage() %></div>
                    </div>
                    <div>
                        <div class="label">Dispense Time:</div>
                        <div class="value"><%= m.getDispenseTime() %></div>
                    </div>
                    <div>
                        <div class="label">Duration:</div>
                        <div class="value">
                            <%= m.getTreatmentPlan() != null ? m.getTreatmentPlan().getStartDate() : "N/A" %> 
                            until 
                            <%= (m.getTreatmentPlan() != null && m.getTreatmentPlan().getEndDate() != null) ? m.getTreatmentPlan().getEndDate() : "Ongoing" %>
                        </div>
                    </div>
                </div>

                <% if ("PENDING".equalsIgnoreCase(status)) { %>
                <form action="${pageContext.request.contextPath}/medicationDispenseServlet" method="POST">
                    <input type="hidden" name="id" value="<%= m.getDispenseID() %>">
                    <button type="submit" class="dispense-btn"><i class="fa-solid fa-prescription-bottle-medical"></i> Mark as Dispensed</button>
                </form>
                <% } %>

                <div class="action-row">
                    <button type="button" class="edit-btn" onclick="openEditModal('<%= m.getDispenseID() %>', '<%= currentCatID %>', '<%= m.getMedicationName().replace("'", "\\'") %>', '<%= m.getDosage().replace("'", "\\'") %>', '<%= m.getDispenseTime().replace("'", "\\'") %>', '<%= m.getMedicationNotes() != null ? m.getMedicationNotes().replace("'", "\\'") : "" %>')">
                        <i class="fa-solid fa-pen"></i> Edit
                    </button>
                    <a href="deleteMedication?id=<%= m.getDispenseID() %>" class="delete-btn" onclick="return confirm('Remove this schedule record?')"><i class="fa-solid fa-trash-can"></i></a>
                </div>
            </div>
            <% } } else { %>
                <div style="text-align:center; padding:40px; color:#999;">
                    <i class="fa-solid fa-box-open" style="font-size: 3em; color: var(--blush); margin-bottom: 10px;"></i>
                    <p>No active prescription profiles assigned.</p>
                </div>
            <% } %>
        </div>
    </div>

    <div id="medModal" class="modal">
        <div class="modal-content">
            <h3 style="margin-top:0; color: var(--text-dark); border-bottom: 1px solid #eee; padding-bottom: 10px;">Add New Prescription Record</h3>
            <form action="${pageContext.request.contextPath}/medicationDispenseServlet" method="POST">
                <input type="hidden" name="action" value="create">
                
                <div class="form-group">
                    <label>Select Cat *</label>
                    <select name="catID" required>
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
                    <label>Medication Name *</label>
                    <input type="text" name="medicationName" placeholder="Enter product identity name" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Dosage Metric *</label>
                        <input type="text" name="dosage" placeholder="e.g., 2.5 ml, 1 tablet" required>
                    </div>
                    <div class="form-group">
                        <label>Dispense Time *</label>
                        <input type="text" name="dispenseTime" placeholder="e.g., Twice daily" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Clinical Care Notes</label>
                    <textarea name="medicationNotes" rows="3" placeholder="Provide extra delivery details here..."></textarea>
                </div>
                <div class="modal-footer">
                    <button type="button" class="cancel-btn" onclick="closeModal()">Cancel Process</button>
                    <button type="submit" class="submit-btn">Save Prescription</button>
                </div>
            </form>
        </div>
    </div>

    <div id="editMedModal" class="modal">
        <div class="modal-content">
            <h3 style="margin-top:0; color: var(--text-dark); border-bottom: 1px solid #eee; padding-bottom: 10px;">Modify Prescription Record</h3>
            <form action="${pageContext.request.contextPath}/medicationDispenseServlet" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="dispenseID" id="editDispenseID">
                
                <div class="form-group">
                    <label>Assigned Cat</label>
                    <select name="catID" id="editCatID" required>
                        <% 
                            if (catList != null && !catList.isEmpty()) {
                                for(cat c : catList) {
                        %>
                            <option value="<%= c.getCatID() %>"><%= c.getCatName() %></option>
                        <% 
                                }
                            } 
                        %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Medication Name *</label>
                    <input type="text" name="medicationName" id="editMedicationName" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Dosage Metric *</label>
                        <input type="text" name="dosage" id="editDosage" required>
                    </div>
                    <div class="form-group">
                        <label>Dispense Time *</label>
                        <input type="text" name="dispenseTime" id="editDispenseTime" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Clinical Care Notes</label>
                    <textarea name="medicationNotes" id="editMedicationNotes" rows="3"></textarea>
                </div>
                <div class="modal-footer">
                    <button type="button" class="cancel-btn" onclick="closeEditModal()">Dismiss</button>
                    <button type="submit" class="submit-btn update-accent">Update Changes</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Create Modal Actions
        function openModal() {
            document.getElementById("medModal").style.display = "block";
        }
        function closeModal() {
            document.getElementById("medModal").style.display = "none";
        }

        // Edit Modal Actions
        function openEditModal(id, catId, medName, dosage, dispenseTime, notes) {
            document.getElementById("editDispenseID").value = id;
            document.getElementById("editCatID").value = catId;
            document.getElementById("editMedicationName").value = medName;
            document.getElementById("editDosage").value = dosage;
            document.getElementById("editDispenseTime").value = dispenseTime;
            document.getElementById("editMedicationNotes").value = notes;
            
            document.getElementById("editMedModal").style.display = "block";
        }
        function closeEditModal() {
            document.getElementById("editMedModal").style.display = "none";
        }

        // Global Modal Dismissal Capture
        window.onclick = function(event) {
            let addModal = document.getElementById("medModal");
            let editModal = document.getElementById("editMedModal");
            if (event.target == addModal) {
                closeModal();
            }
            if (event.target == editModal) {
                closeEditModal();
            }
        }
    </script>
</body>
</html>