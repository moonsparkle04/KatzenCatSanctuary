<%-- 
    Document   : volunteerUser
    Created on : May 8, 2026, 9:12:59 PM
    Author     : user-pc
--%>

<%@page import="model.user"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.volunteerApplication" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Volunteer - Katzen Cat Sanctuary</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root {
            --dark-pink: #e47d94;
            --pink: #ed9da7;
            --soft-pink: #f3bfc3;
            --light-pink: #f7dadb;
            --sage-green: #e9edc9;
            --forest-green: #2d4628;
            --white: #ffffff;
            --text-dark: #4a3b3d;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fdfdf5; /* Light cream */
            color: var(--forest-green);
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin:  auto;
            background-color: var(--white);
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.05);
        }

        /* Header & Logout */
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

        /* Navigation Pill Bar */
        nav {
            background-color: var(--sage-green);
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

        /* Volunteer Form Styling */
        .volunteer-container {
            max-width: 120000px;
            margin: auto;
            padding: 20px;
        }

        h2, h3 { 
            color: black; 
            border-bottom: 2px solid var(--light-pink);
            padding-bottom: 10px;
            margin-top: 30px;
        }

        .form-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 15px;
        }

        .full-width { grid-column: span 2; }

        label { 
            font-weight: 600; 
            display: block; 
            margin-bottom: 8px; 
            color: var(--text-dark);
        }

        input[type="text"], input[type="email"], input[type="date"], select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--soft-pink);
            border-radius: 8px;
            background: #fffcfd;
            box-sizing: border-box;
            font-family: inherit;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--dark-pink);
            box-shadow: 0 0 5px var(--light-pink);
        }

        /* Date Input Container */
        .calendar-container {
            background: var(--light-pink);
            padding: 20px;
            border-radius: 12px;
            margin-top: 10px;
        }

        /* Checkbox Grid */
        .checkbox-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            background: var(--light-pink);
            padding: 20px;
            border-radius: 12px;
            margin-top: 10px;
        }

        .checkbox-grid label {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: normal;
            cursor: pointer;
            margin-bottom: 0;
        }

        /* Submit Button */
        .submit-btn {
            background-color: var(--dark-pink);
            color: white;
            padding: 16px 30px;
            border: none;
            border-radius: 50px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            margin-top: 40px;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            background-color: #d1667d;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(228, 125, 148, 0.3);
        }

        /* History Dashboard Display */
        .history-section {
            background: white;
            border: 1px solid var(--soft-pink);
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 40px;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.01);
        }

        .app-status-card {
            background: #ffffff;
            border: 1px solid #eef0eb;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .app-status-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border-color: var(--pink);
        }

        .app-meta h4 {
            margin: 0 0 8px 0;
            color: var(--forest-green);
            font-size: 1.05rem;
        }

        .app-meta p {
            margin: 4px 0;
            font-size: 0.9rem;
            color: #555;
        }

        .app-actions {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        
        .btn-edit {
            background: white; 
            color: black; 
            border: 2px solid black; 
            padding: 6px 60px; 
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
        .btn-edit:hover {
            background-color: #d8deb2;
        }

        .btn-delete {
            background: red; 
            color: black; 
            border: none; 
            padding: 5px 100px; 
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 600; 
            cursor: pointer; 
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: background 0.2s;

        }
        .btn-delete:hover {
            background-color: #fca5a5;
        }

        .status-badge {
            padding: 6px 18px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: inline-block;
            text-align: center;
            min-width: 95px;
        }
        
        .status-PENDING { background: #fef3c7; color: #92400e; border: 1px solid #fcd34d; }
        .status-APPROVED { background: #dcfce7; color: #166534; border: 1px solid #86efac; }
        .status-REJECTED { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; }

        /* Detail Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0; 
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            z-index: 2000;
            justify-content: center;
            align-items: center;
            /* FIX: Allows page to scroll if modal content is taller than viewport */
            overflow-y: auto; 
            padding: 20px 0; /* Extra breathing room on mobile screens */
        }

        .modal-content {
            background: var(--white);
            padding: 30px;
            border-radius: 14px;
            max-width: 600px;
            width: 90%;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            position: relative;
            /* FIX: Caps the form size and handles long content scroll inside */
            max-height: 85vh; 
            overflow-y: auto;
            box-sizing: border-box;
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid var(--light-pink);
            padding-bottom: 10px;
            margin-bottom: 20px;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #888;
        }

        .modal-close:hover { color: var(--dark-pink); }

        .detail-row {
            margin-bottom: 12px;
            font-size: 0.95rem;
            line-height: 1.5;
        }

        .detail-row strong { color: var(--text-dark); }
    </style>
</head>
<body>

<div class="container">
    <header>
        <div>
            <h1 style="margin:0; color: var(--forest-green);">Katzen Cat Sanctuary</h1>
            <small>Welcome, ${username}</small>
        </div>
        <a href="LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

    <nav id="mainNav">
        <a href="${pageContext.request.contextPath}/user-homepage.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="${pageContext.request.contextPath}/surrenderingServlet"><i class="fa-solid fa-flag"></i> Surrender</a>
        <a href="${pageContext.request.contextPath}/adoptionServlet"><i class="fa-solid fa-paw"></i> Adopt</a>
        <a href="${pageContext.request.contextPath}/volunteerServlet" class="active"><i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
        <a href="${pageContext.request.contextPath}/donationServlet"><i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
        <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fa-solid fa-user"></i> Profile</a>
    </nav>

    <div class="volunteer-container">
        
        <% if ("true".equals(request.getParameter("success"))) { %>
            <div id="successAlert" style="background-color:#e9edc9; border:1.5px solid; color:#2d4628; padding: 15px 20px; border-radius: 10px; margin-bottom: 25px; display: flex; align-items: center; gap: 10px; font-weight: 500; box-shadow: 0 4px rgba(0,0,0,0.02);">
                <i class="fa-solid fa-circle-check" style="color: #2d4628; font-size: 1.2rem;"></i>
                <span>Your application has been successfully processed!</span>
            </div>
        <% } %>

        <div class="history-section">
            <h3 style="margin-top: 0; border-bottom: 2px solid var(--pink); padding-bottom: 8px;">Your Applications Sent</h3>
            <p style="color: #666; font-size: 0.95rem; margin-bottom: 20px;">Track the real-time review status of your applications (Click to view full details):</p>
            
            <% 
                List<volunteerApplication> myVolunteerApps = (List<volunteerApplication>) request.getAttribute("myVolunteerApps"); 

                if(myVolunteerApps != null && !myVolunteerApps.isEmpty()) { 
                    for(volunteerApplication a : myVolunteerApps) { 
                        String appStatus = (a.getStatus() != null) ? a.getStatus().toUpperCase() : "PENDING";

                        // Escape quotes cleanly for explicit JS parameters
                        String tasks = (a.getTasks() != null) ? a.getTasks().replace("'", "\\'") : "None Selected";
                        String availability = (a.getAvailability() != null) ? a.getAvailability().replace("'", "\\'") : "N/A";
                        String experience = (a.getExperience() != null) ? a.getExperience().replace("'", "\\'") : "None stated";
                        String skills = (a.getSkills() != null) ? a.getSkills().replace("'", "\\'") : "None stated";
                        String motivation = (a.getMotivation() != null) ? a.getMotivation().replace("'", "\\'") : "None stated";

                        int appId = a.getVolunteerID(); 
            %>
                <div class="app-status-card" onclick="openDetailsModal('<%= appStatus %>', '<%= tasks %>', '<%= availability %>', '<%= experience %>', '<%= skills %>', '<%= motivation %>')">
                    <div class="app-meta">
                        <h4><i class="fa-solid fa-handshake-angle" style="color: var(--dark-pink); margin-right: 5px;"></i> Volunteer Request</h4>
                        <p><strong>Tasks Interested:</strong> <%= (a.getTasks() != null) ? a.getTasks() : "None Selected" %></p>
                        <p><strong>Availability:</strong> <%= (a.getAvailability() != null) ? a.getAvailability() : "N/A" %></p>
                    </div>

                    <div class="app-actions">
                        <span class="status-badge status-<%= appStatus %>">
                            <%= appStatus %>
                        </span>

                        <% if("PENDING".equals(appStatus)) { %>
                            <div style="margin-top: 15px; display: flex; gap: 10px;" onclick="event.stopPropagation();">
                                <button type="button" class=" btn-edit" style="margin:0;"
                                    onclick="openEditModal('<%= a.getVolunteerID() %>', '<%= availability %>', '<%= tasks %>','<%= skills %>','<%= experience %>','<%= motivation %>')">
                                    <i class="fa-regular fa-pen-to-square"></i> Edit
                                </button>

                                <form action="${pageContext.request.contextPath}/volunteerServlet" method="POST" onsubmit="return confirm('Cancel this application?');" style="margin:0; display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= a.getVolunteerID() %>">
                                    <button type="submit" class=" btn-delete" style="margin:0;">
                                        <i class="fa-regular fa-trash-can"></i> Delete
                                    </button>
                                </form>
                            </div>
                        <% } %>                  
                    </div>
                </div>

                <!-- FIXED: Added correct Wrapper ID, Field IDs, and Form targeting name matching your JS code script -->
                <div id="editModalWrapper" class="modal" style="display:none;">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h3 style="color: black; margin:0; border:none;">Edit Volunteer Application</h3>
                            <button type="button" class="modal-close" onclick="closeEditModal()">&times;</button>
                        </div>
                        <form action="${pageContext.request.contextPath}/volunteerServlet" method="POST" id="editModalForm">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="volunteerID" id="editVolunteerID">

                            <section>
                                <h3>Availability *</h3>
                                <div class="calendar-container">
                                    <div class="form-group">
                                        <div>
                                            <label for="editDateMode">Selection Mode</label>
                                            <select id="editDateMode" onchange="toggleEditDateRange()">
                                                <option value="single">Single Specific Date</option>
                                                <option value="range">Date Range / Duration</option>
                                            </select>
                                        </div>
                                        <div>
                                            <label id="editPrimaryDateLabel">Select Date *</label>
                                            <input type="date" id="editStartDate" name="availabilityStart" required>
                                        </div>
                                    </div>

                                    <div class="form-group" id="editEndDateWrapper" style="display: none;">
                                        <div></div>
                                        <div>
                                            <label>End Date *</label>
                                            <input type="date" id="editEndDate" name="availabilityEnd">
                                        </div>
                                    </div>
                                </div>
                            </section>

                            <section>
                                <h3>Task Interests *</h3>
                                <div class="checkbox-grid">
                                    <label><input type="checkbox" name="tasks" value="Cat Care"> Cat Care</label>
                                    <label><input type="checkbox" name="tasks" value="Socialization"> Cat Socialization and Play</label>
                                    <label><input type="checkbox" name="tasks" value="Medical"> Medical Assistance</label>
                                    <label><input type="checkbox" name="tasks" value="Admin"> Administrative Work</label>
                                    <label><input type="checkbox" name="tasks" value="Fundraising"> Fundraising and Events</label>
                                    <label><input type="checkbox" name="tasks" value="Maintenance"> Facility Maintenance</label>
                                    <label><input type="checkbox" name="tasks" value="Photography"> Photography and Social Media</label>
                                    <label><input type="checkbox" name="tasks" value="Adoption"> Adoption Support</label>
                                </div>
                            </section>

                            <section>
                                <h3>Experience & Motivation</h3>
                                <label>Previous Volunteer or Animal Care Experience</label>
                                <textarea name="experience" id="editExperience" rows="2"></textarea>

                                <label style="margin-top:10px;">Special Skills or Interests</label>
                                <textarea name="skills" id="editSkills" rows="2"></textarea>

                                <label style="margin-top:10px;">Why do you want to volunteer with us? *</label>
                                <textarea name="motivation" id="editMotivation" rows="2" required></textarea>
                            </section> 

                            <button type="submit" class="submit-btn" style="margin-top:20px;">Update Application</button>
                            <button type="button" onclick="closeEditModal()" style="width:100%; background:none; border:none; cursor:pointer; margin-top:10px; color:#666;">Cancel</button>
                        </form>
                    </div>
                </div>
            <% 
                    } 
                } else {
            %>
                <p style="text-align: center; color: #888; padding: 15px; background: #ffffff; border: 1px dashed #ccc; border-radius: 8px; margin: 0;">You haven't submitted any volunteer applications yet.</p>
            <% } %>
        </div>
            
        <h2 style="border:none; margin-top:0;">New Volunteer Application</h2>
        <p>Join our team and help us care for cats in need. Please fill out the form below.</p>

        <form action="${pageContext.request.contextPath}/volunteerServlet" method="POST" id="volunteerForm">
            <section>
                <h3>Availability *</h3>
                <p><small>Select your preferred dates to volunteer on the calendar.</small></p>
                <div class="calendar-container">
                    <div class="form-group">
                        <div>
                            <label for="dateMode">Selection Mode</label>
                            <select id="dateMode" onchange="toggleDateRange()">
                                <option value="single">Single Specific Date</option>
                                <option value="range">Date Range / Duration</option>
                            </select>
                        </div>
                        <div>
                            <label id="primaryDateLabel">Select Date *</label>
                            <input type="date" id="startDate" name="availabilityStart" required>
                        </div>
                    </div>
                    
                    <div class="form-group" id="endDateWrapper" style="display: none;">
                        <div></div>
                        <div>
                            <label>End Date *</label>
                            <input type="date" id="endDate" name="availabilityEnd">
                        </div>
                    </div>
                </div>
            </section>

            <section>
                <h3>Task Interests *</h3>
                <p><small>What tasks are you interested in?</small></p>
                <div class="checkbox-grid">
                    <label><input type="checkbox" name="tasks" value="Cat Care"> Cat Care (feeding, grooming, cleaning)</label>
                    <label><input type="checkbox" name="tasks" value="Socialization"> Cat Socialization and Play</label>
                    <label><input type="checkbox" name="tasks" value="Medical"> Medical Assistance</label>
                    <label><input type="checkbox" name="tasks" value="Admin"> Administrative Work</label>
                    <label><input type="checkbox" name="tasks" value="Fundraising"> Fundraising and Events</label>
                    <label><input type="checkbox" name="tasks" value="Maintenance"> Facility Maintenance</label>
                    <label><input type="checkbox" name="tasks" value="Photography"> Photography and Social Media</label>
                    <label><input type="checkbox" name="tasks" value="Adoption"> Adoption Support</label>
                </div>
            </section>

            <section>
                <h3>Experience & Motivation</h3>
                <label>Previous Volunteer or Animal Care Experience</label>
                <textarea name="experience" placeholder="Describe any relevant experience you have" rows="3"></textarea>

                <label style="margin-top:15px;">Special Skills or Interests</label>
                <textarea name="skills" placeholder="e.g., photography, social media, veterinary background..." rows="3"></textarea>

                <label style="margin-top:15px;">Why do you want to volunteer with us? *</label>
                <textarea name="motivation" placeholder="Tell us what motivates you to volunteer" rows="3" required></textarea>
            </section>

            <button type="submit" class="submit-btn">Submit Volunteer Application</button>
        </form>
    </div>
</div>

<div id="detailsModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3 style="margin:0; border:none; color: var(--forest-green);"><i class="fa-solid fa-circle-info"></i> Application Details</h3>
            <button class="modal-close" onclick="closeDetailsModal()">&times;</button>
        </div>
        <div class="modal-body">
            <div class="detail-row"><strong>Status:</strong> <span id="modalStatus" class="status-badge"></span></div>
            <hr style="border:0; border-top:1px solid var(--light-pink); margin:15px 0;">
            <div class="detail-row"><strong>Tasks Chosen:</strong> <p id="modalTasks" style="margin:4px 0 12px 0; background:#fdfdf5; padding:8px; border-radius:6px;"></p></div>
            <div class="detail-row"><strong>Availability window:</strong> <span id="modalAvailability"></span></div>
            <div class="detail-row" style="margin-top:12px;"><strong>Prior Animal Experience:</strong> <p id="modalExp" style="margin:4px 0 12px 0; background:#fdfdf5; padding:8px; border-radius:6px; font-style:italic;"></p></div>
            <div class="detail-row"><strong>Special Skills/Interests:</strong> <p id="modalSkills" style="margin:4px 0 12px 0; background:#fdfdf5; padding:8px; border-radius:6px; font-style:italic;"></p></div>
            <div class="detail-row"><strong>Motivation Summary:</strong> <p id="modalMotiv" style="margin:4px 0 0 0; background:#fff5f6; padding:10px; border:1px solid var(--soft-pink); border-radius:6px;"></p></div>
        </div>
    </div>
</div>

<script>
    function toggleDateRange() {
        const mode = document.getElementById("dateMode").value;
        const endWrapper = document.getElementById("endDateWrapper");
        const endDateInput = document.getElementById("endDate");
        const primaryLabel = document.getElementById("primaryDateLabel");

        if (mode === "range") {
            endWrapper.style.display = "grid";
            endDateInput.required = true;
            primaryLabel.innerText = "Start Date *";
        } else {
            endWrapper.style.display = "none";
            endDateInput.required = false;
            endDateInput.value = "";
            primaryLabel.innerText = "Select Date *";
        }
    }
    
    function openEditModal(id, availability, tasks, skills, experience, motivation) {
        document.getElementById('editVolunteerID').value = id;

        const editStartDateInput = document.getElementById('editStartDate');
        const editEndDateInput = document.getElementById('editEndDate');
        const editDateMode = document.getElementById('editDateMode');
        const editEndDateWrapper = document.getElementById('editEndDateWrapper');
        const editPrimaryLabel = document.getElementById('editPrimaryDateLabel');

        if (availability.includes(" to ")) {
            const dates = availability.split(" to ");
            editStartDateInput.value = dates[0].trim();
            editEndDateInput.value = dates[1].trim();
            editDateMode.value = "range";
            editEndDateWrapper.style.display = "grid";
            editEndDateInput.required = true;
            editPrimaryLabel.innerText = "Start Date *";
        } else {
            editStartDateInput.value = availability.trim();
            editEndDateInput.value = "";
            editDateMode.value = "single";
            editEndDateWrapper.style.display = "none";
            editEndDateInput.required = false;
            editPrimaryLabel.innerText = "Select Date *";
        }

        // Pre-check corresponding checkboxes
        const checkBoxes = document.querySelectorAll('#editModalForm input[name="tasks"]');
        checkBoxes.forEach(cb => {
            cb.checked = tasks.includes(cb.value);
        });

        // Populate text areas
        document.getElementById('editExperience').value = experience === "None stated" ? "" : experience;
        document.getElementById('editSkills').value = skills === "None stated" ? "" : skills;
        document.getElementById('editMotivation').value = motivation === "None stated" ? "" : motivation;

        document.getElementById('editModalWrapper').style.display = 'flex';
    }

    function closeEditModal() {
        document.getElementById('editModalWrapper').style.display = 'none';
    }

    function toggleEditDateRange() {
        const mode = document.getElementById("editDateMode").value;
        const endWrapper = document.getElementById("editEndDateWrapper");
        const endDateInput = document.getElementById("editEndDate");
        const primaryLabel = document.getElementById("editPrimaryDateLabel");

        if (mode === "range") {
            endWrapper.style.display = "grid";
            endDateInput.required = true;
            primaryLabel.innerText = "Start Date *";
        } else {
            endWrapper.style.display = "none";
            endDateInput.required = false;
            endDateInput.value = "";
            primaryLabel.innerText = "Select Date *";
        }
    }

    function openDetailsModal(status, tasks, availability, experience, skills, motivation) {
        document.getElementById("modalStatus").innerText = status;
        document.getElementById("modalStatus").className = "status-badge status-" + status;
        document.getElementById("modalTasks").innerText = tasks;
        document.getElementById("modalAvailability").innerText = availability;
        document.getElementById("modalExp").innerText = experience;
        document.getElementById("modalSkills").innerText = skills;
        document.getElementById("modalMotiv").innerText = motivation;
        
        document.getElementById("detailsModal").style.display = "flex";
    }

    function closeDetailsModal() {
        document.getElementById("detailsModal").style.display = "none";
    }

    // FIXED: Unified click-outside handler checking all modals safely
    window.onclick = function(event) {
        const detailsModal = document.getElementById("detailsModal");
        const editModal = document.getElementById("editModalWrapper");
        
        if (event.target === detailsModal) {
            detailsModal.style.display = "none";
        }
        if (event.target === editModal) {
            editModal.style.display = "none";
        }
    }

    document.addEventListener("DOMContentLoaded", function() {
        const form = document.getElementById("volunteerForm");
        const today = new Date().toISOString().split('T')[0];
        
        // Add dynamic min date restrictions to both forms
        if(document.getElementById("startDate")) document.getElementById("startDate").min = today;
        if(document.getElementById("endDate")) document.getElementById("endDate").min = today;
        if(document.getElementById("editStartDate")) document.getElementById("editStartDate").min = today;
        if(document.getElementById("editEndDate")) document.getElementById("editEndDate").min = today;

        document.getElementById("startDate").addEventListener("change", function() {
            document.getElementById("endDate").min = this.value;
        });
        document.getElementById("editStartDate").addEventListener("change", function() {
            document.getElementById("editEndDate").min = this.value;
        });
        
        form.addEventListener("submit", function(e) {
            const tasks = document.querySelectorAll('#volunteerForm input[name="tasks"]:checked');
            const mode = document.getElementById("dateMode").value;
            const startVal = document.getElementById("startDate").value;
            const endVal = document.getElementById("endDate").value;
            
            let errors = [];

            if (!startVal) {
                errors.push("Please pick a valid target date option on the calendar configuration.");
            }
            if (mode === "range" && endVal && startVal > endVal) {
                errors.push("Your chosen End Date cannot sit chronologically earlier than your application Start Date.");
            }
            if (tasks.length === 0) {
                errors.push("Please select at least one task interest.");
            }

            if (errors.length > 0) {
                e.preventDefault();
                alert(errors.join("\n"));
            }
        });

        const successAlert = document.getElementById("successAlert");
        if (successAlert) {
            setTimeout(function() {
                successAlert.style.transition = "opacity 0.5s ease";
                successAlert.style.opacity = "0";
                setTimeout(function() {
                    successAlert.remove();
                }, 500);
            }, 5000);
        }
    });
</script>
</body>
</html>