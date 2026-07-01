<%@page import="java.util.List"%>
<%@ page import="java.util.*, model.surrenderingApplication" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Surrender Application - Katzen</title>
    <link rel="stylesheet" type="text/css" href="style/surrender.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/froala-editor@4.1.0/css/froala_editor.pkgd.min.css" rel="stylesheet" type="text/css" />
    <style>
        :root {
            --darkest-pink:#e47d94;
            --dark-pink:#e47d94;
            --pink:#ed9da7;
            --soft-pink:#f3bfc3;
            --light-pink:#f7dadb;
            --text-muted: #777;
            --danger: #e74c3c;
        }

        * {
            box-sizing: border-box;
            font-family: "Segoe UI", sans-serif;
        }

        body {
            margin: 0;
            background-color: #ffffff;
            color: black;
            padding: 20px;
        }

        /* =========================
           SECTION CONTAINERS
        ========================= */
        .list-container,
        .container {
            max-width: 1250px;
            margin: 30px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 14px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.05);
        }

        /* =========================
           HEADINGS
        ========================= */
        h2 {
            margin-top: 0;
            color: var(--darkest-pink);
        }

        .subtitle {
            color: var(--text-muted);
            margin-bottom: 25px;
        }

        /* =========================
           4-COLUMN APPLICATION GRID LAYOUT
        ========================= */
        .application-list {
            display: grid;
            /* Sets up an exact 4-column layout on large viewports */
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 20px;
        }

        .application-card {
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 20px;
            background: #ffffff;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            cursor: pointer;
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .application-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
            gap: 10px;
        }

        .status {
            font-size: 0.75rem;
            padding: 4px 10px;
            border-radius: 20px;
            background: #fff3cd;
            color: #856404;
            font-weight: 600;
            white-space: nowrap;
        }

        /* Full details panel */
        .full-details {
            margin-top: 10px;
        }

        /* Delete button */
        .delete-btn {
            margin-top: 12px;
            width: 100%;
            border: none;
            padding: 12px;
            border-radius: 8px;
            background: var(--danger);
            color: white;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
        }

        .delete-btn:hover {
            background: #c9302c;
        }

        .empty-msg {
            padding: 15px;
            background: #f9f9f9;
            border-radius: 10px;
            color: var(--text-muted);
            grid-column: span 4;
        }

        /* =========================
           FORM SECTION
        ========================= */
        form {
            margin-top: 25px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 26px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .form-group label {
            font-weight: 600;
            margin-bottom: 6px;
            font-size: 0.9rem;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            padding: 14px 16px;
            border-radius: 12px;
            border: 1px solid #ddd;
            background: #f6fbf4;
            font-size: 0.95rem;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-group:nth-child(7),
        .form-group:nth-child(8),
        .form-group:nth-child(9),
        .form-group:nth-child(10) {
            grid-column: span 2;
        }

        button[type="submit"].submit-btn {
            width: 100%;
            padding: 12px;
            background-color: var(--pink); 
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
            margin-top: 10px;
        }

        button[type="submit"].submit-btn:hover {
            transform: translateY(-1px);
        }

        /* =========================
           RESPONSIVE RE-GRIDDING
        ========================= */
        @media (max-width: 1024px) {
            .application-list {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .application-list {
                grid-template-columns: 1fr;
            }
            .form-grid {
                grid-template-columns: 1fr;
            }
            .form-group {
                grid-column: span 1 !important;
            }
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
        
        /* ===== MODAL BACKDROP ===== */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding: 40px 0;
            overflow-y: auto;
            z-index: 9999;
        }

        .modal-card {
            width: 500px;
            max-height: 90vh;
            overflow-y: auto;
            background: #fff;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 18px;
            color: #e47d94;
        }

        .close-btn {
            background: none;
            border: none;
            font-size: 22px;
            cursor: pointer;
        }

        .modal-form .form-row {
            margin-bottom: 15px;
            display: flex;
            flex-direction: column;
        }

        .modal-form label {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .modal-form input,
        .modal-form textarea {
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ddd;
            outline: none;
            font-size: 14px;
        }

        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .btn-save {
            flex: 1;
            background: #e47d94;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

        .hidden {
            display: none;
        }

        .drop-zone {
            height: 150px;
            padding: 25px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            cursor: pointer;
            border: 2px dashed var(--pink);
            border-radius: 15px;
            transition: 0.3s;
        }
    </style>
</head>
<body>
    <script type="text/javascript" src="https://cdn.jsdelivr.net/npm/froala-editor@latest/js/froala_editor.pkgd.min.js"></script>
    
    <div class="list-container">
        <header>
            <div>
                <h1 style="margin:0">Katzen Cat Sanctuary</h1>
                <small>Welcome, ${username}</small>
            </div>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
        </header>

        <nav id="mainNav">
            <a href="${pageContext.request.contextPath}/user-homepage.jsp"><i class="fa-solid fa-house"></i> Home</a>
            <a href="${pageContext.request.contextPath}/surrenderingServlet" class="active"><i class="fa-solid fa-flag"></i> Surrender</a>
            <a href="${pageContext.request.contextPath}/adoptionServlet"><i class="fa-solid fa-paw"></i> Adopt</a>
            <a href="${pageContext.request.contextPath}/volunteerServlet"><i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
            <a href="${pageContext.request.contextPath}/donationServlet"><i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
        </nav>
        
        <section>
            <h2 style="color: black;">My Surrender Applications</h2>
            <p class="subtitle" style="margin:0;">Track the status of your current requests</p>
            
            <div class="application-list">
                <%
                    List<surrenderingApplication> apps = (List<surrenderingApplication>) request.getAttribute("applications");
                    if (apps == null || apps.isEmpty()){
                %>
                    <p class="empty-msg">You have no pending surrender applications.</p>
                <%
                    } else {
                        for (surrenderingApplication app : apps) {
                %>
                <div class="application-card">
                    
                    <div class="card-header">
                        <div>
                            <div style="font-weight:600; font-size:15px;">
                                Surrenderer: <%= app.getFullname() %>
                            </div>
                            <div style="font-size:13px; color:#777; margin-top:4px;">
                                Submitted: <%= app.getSentTime() %>
                            </div>
                        </div>
                        <span class="status"><%= app.getApplicationStatus() %></span>
                    </div>

                    <div style="margin-top:10px; font-size:14px;">
                        <strong>Application Summary:</strong><br>
                        Cat Name: <%= app.getCatName() %><br>
                        Reason: <%= app.getReason() %>
                    </div>
                    
                    <% if (app.getHealth_Image_Path() != null) { %>
                        <img src="<%= request.getContextPath() + "/" + app.getHealth_Image_Path() %>" style="max-width:100%; border-radius:8px; margin-top:10px;">
                    <% } %>

                    <div class="full-details hidden" style="margin-top:16px; font-size:14px;">
                        <hr style="margin:14px 0; border: 0; border-top: 1px solid #eee;">
                        <p><strong>Age:</strong> <%= app.getCatAge() %></p>
                        <p><strong>Breed:</strong> <%= app.getBreed() %></p>
                        <p><strong>Gender:</strong> <%= app.getGender() %></p>
                        <p><strong>Health:</strong> <%= app.getHealthCondition() %></p>
                        <p><strong>Behavior:</strong> <%= app.getCatBehavior() %></p>
                        <p><strong>Reason:</strong> <%= app.getReason() %></p>
                        <p><strong>Vaccine Status:</strong> <%= app.getVaccineStatus() %></p>
                        <p><strong>Spayed/Neutered:</strong> <%= app.getSpayedNeutered() %></p>
                        <p><strong>Address:</strong> <%= app.getAddress() %></p>
                        <p><strong>Phone:</strong> <%= app.getPhoneNumber() %></p>
                        <p><strong>Emergency Contact:</strong> <%= app.getEmergencyPhone() %></p>
                    </div>
                    
                    <button 
                        onclick="event.stopPropagation(); openEditForm(
                            '<%= app.getSurrenderingID() %>',
                            '<%= app.getCatName() %>',
                            '<%= app.getCatAge() %>',
                            '<%= app.getBreed() %>',
                            '<%= app.getGender() %>',
                            '<%= app.getHealthCondition() %>',
                            '<%= app.getCatBehavior() %>',
                            '<%= app.getReason()%>',
                            '<%= app.getVaccineStatus() %>',
                            '<%= app.getSpayedNeutered() %>',
                            '<%= app.getAddress() %>',
                            '<%= app.getPhoneNumber() %>',
                            '<%= app.getEmergencyPhone() %>',
                            '<%= app.getHealth_Image_Path() %>'
                        )"
                        style="
                            width:100%;
                            background:white;
                            color: black;
                            border: 2px solid black;
                            padding:12px;
                            border-radius:8px;
                            font-size:14px;
                            font-weight:600;
                            cursor:pointer;
                            margin-top:15px;
                        "><i class="fa-regular fa-pen-to-square"></i> Edit</button>
                        
                    <form action="${pageContext.request.contextPath}/surrenderingServlet"
                          method="POST"
                          onclick="event.stopPropagation();"
                          enctype="multipart/form-data"
                          style="margin-top:10px;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="surrenderID" value="<%= app.getSurrenderingID() %>">
                        <button type="submit" onclick="return confirm('Delete this application?')" class="delete-btn">
                            <i class="fa-regular fa-trash-can"></i> Delete
                        </button>
                    </form>
                </div>
                <%
                        }
                    }
                %>  
            </div>
        </section>

        <section style="margin-top: 50px;">
            <h2 style="color: black;">Cat Surrender Application</h2>
            <div class="container">
                <%
                    String message = (String) request.getAttribute("message");
                    if (message != null) {
                %>
                    <p style="color: green;"><%= message %></p>
                <%
                    }
                %>

                <form id="surrenderForm" action="${pageContext.request.contextPath}/surrenderingServlet" method="POST" enctype="multipart/form-data">
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Cat Name *</label>
                            <input type="text" id="catName" name="catName" placeholder="e.g: Mao, Minnie" required>
                        </div>
                        <div class="form-group">
                            <label>Cat Age *</label>
                            <input type="number" id="catAge" name="catAge" placeholder="In year" required>
                        </div>
                        <div class="form-group">
                            <label>Breed</label>
                            <input type="text" id="breed" name="breed" placeholder="e.g: Siamese, Sphynx">
                        </div>
                        <div class="form-group">
                            <label>Gender *</label>
                            <select id="gender" name="gender" required>
                                <option value="">Select</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Vaccinated *</label>
                            <select id="vaccineStatus" name="vaccineStatus" required>
                                <option value="Yes">Yes</option>
                                <option value="No">No</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Spayed / Neutered *</label>
                            <select id="spayedNeutered" name="spayedNeutered" required>
                                <option value="Yes">Yes</option>
                                <option value="No">No</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Health Condition</label>
                            <textarea id="healthCondition" name="healthCondition" placeholder="Please enter the cat's health condition in detail."></textarea>
                        </div>
                        <div class="form-group">
                            <label>Behavior</label>
                            <textarea id="catBehavior" name="catBehavior" placeholder="Explain the cat's behavior and activity at home."></textarea>
                        </div>
                        <div class="form-group">
                            <label>Reason for Surrender *</label>
                            <textarea id="reason" name="reason" placeholder="Please be honest and give a solid reason." required></textarea>
                        </div>
                        <div class="form-group">
                            <label>Address</label>
                            <textarea id="address" name="address" placeholder="Your residential address"></textarea>
                        </div>
                        <div class="form-group">
                            <label>Phone Number *</label>
                            <input type="text" id="phoneNumber" name="phoneNumber" placeholder="e.g: 017-7775555" required>
                        </div>
                        <div class="form-group">
                            <label>Emergency Phone</label>
                            <input type="text" id="emergencyPhone" name="emergencyPhone" placeholder="e.g: 018-8889999">
                        </div>
                        <button type="submit" class="submit-btn">Submit Application</button>
                    </div>
                </form>
            </div>
        </section>
    </div>

    <script>
        // Click event listener to handle details collapse toggles correctly on .application-card elements
        document.querySelectorAll('.application-card').forEach(card => {
            card.addEventListener('click', function(e) {
                if (!e.target.closest('button') && !e.target.closest('form')) {
                    const details = card.querySelector('.full-details');
                    details.classList.toggle('hidden');
                }
            });
        });

        function closeEditForm() {
            document.getElementById("editFormContainer").classList.add("hidden");
        }

        function openEditForm(id, name, age, breed, gender, health, behavior, reason, vaccine, spayed, address, phone, emergencyPhone, imagePath) {
            document.getElementById("editFormContainer").classList.remove("hidden");
            document.getElementById("editID").value = id;
            document.getElementById("editCatName").value = name;
            document.getElementById("editCatAge").value = age;
            document.getElementById("editBreed").value = breed;
            document.getElementById("editGender").value = gender;
            document.getElementById("editHealthCondition").value = health;
            document.getElementById("editBehavior").value = behavior;
            document.getElementById("editReason").value = reason;
            document.getElementById("editSpayedNeutered").value = spayed;
            document.getElementById("editAddress").value = address;
            document.getElementById("editVaccineStatus").value = vaccine;
            document.getElementById("editPhoneNumber").value = phone;
            document.getElementById("editEmergencyPhone").value = emergencyPhone;
            
            const imgPreview = document.getElementById("editImagePreview");
            if (imagePath && imagePath !== "null" && imagePath !== "") {
                imgPreview.src = "<%= request.getContextPath() %>/" + imagePath;
                imgPreview.style.display = "block";
            } else {
                imgPreview.style.display = "none";
            }
        }
    </script>

    <div id="editFormContainer" class="hidden modal-overlay">
        <div class="modal-card">
            <div class="modal-header">
                <h3>Edit Surrender Application</h3>
                <button type="button" class="close-btn" onclick="closeEditForm()">×</button>
            </div>
            <form action="surrenderingServlet" method="POST" class="modal-form">
                <input type="hidden" name="action" value="update">
                <input type="hidden" id="editID" name="surrenderingID">

                <div class="form-row">
                    <label>Cat Name</label>
                    <input type="text" id="editCatName" name="catName">
                </div>
                <div class="form-row">
                    <label>Cat Age</label>
                    <input type="number" id="editCatAge" name="catAge">
                </div>
                <div class="form-row">
                    <label>Breed</label>
                    <input type="text" id="editBreed" name="breed">
                </div>
                <div class="form-row">
                    <label>Gender</label>
                    <input type="text" id="editGender" name="gender">
                </div>
                <div class="form-row">
                    <label>Health Condition</label>
                    <input type="text" id="editHealthCondition" name="healthCondition">
                </div>
                <div class="form-row">
                    <label>Behavior</label>
                    <input type="text" id="editBehavior" name="catBehavior">
                </div>
                <div class="form-row">
                    <label>Reason</label>
                    <textarea id="editReason" name="reason"></textarea>
                </div>
                <div class="form-row">
                    <label>Vaccine Status</label>
                    <input type="text" id="editVaccineStatus" name="vaccineStatus">
                </div>
                <div class="form-row">
                    <label>Spayed/Neutered</label>
                    <input type="text" id="editSpayedNeutered" name="spayedNeutered">
                </div>
                <div class="form-row">
                    <label>Address</label>
                    <textarea id="editAddress" name="address"></textarea>
                </div>
                <div class="form-row">
                    <label>Phone Number</label>
                    <input type="text" id="editPhoneNumber" name="phoneNumber">
                </div>
                <div class="form-row">
                    <label>Emergency Phone</label>
                    <input type="text" id="editEmergencyPhone" name="emergencyPhone">
                </div>
                <div class="form-row">
                    <label>Current Health Image</label>
                    <img id="editImagePreview" src="" style="max-width:150px; border-radius:8px; display:none; margin-top:5px;">
                </div>
                <div class="button-group">
                    <button type="submit" class="btn-save">Save Changes</button>
                    <button type="button" class="btn-cancel" onclick="closeEditForm()">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>