<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.volunteerApplication" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Volunteers - Katzen</title>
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
            --bg-cream: #fdfdf5;
            --approve-green: ##12de0b;
        }

        body { 
               font-family: 'Segoe UI', sans-serif;
               background-color: var(--bg-cream);
               margin: 0; padding: 20px;
        }
        .container { 
            max-width: 1200px;
            margin: auto;
            background: var(--white);
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.05);
        }

        header {
            display: flex; 
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        nav {
            background-color: #e9edc9; /* Light sage */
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
            display: flex;
            align-items: center;
            gap: 8px;
        }

        nav a.active {
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        nav a i {
            font-size: 1rem;
        }

        /* Clickable Application Card Styles */
        .app-card {
            border: 1px solid #eee;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            position: relative;
            background: #fff;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .app-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.06);
            border-color: var(--pink);
        }

        .status-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: bold;
        }
        
        .status-PENDING { background: #fef3c7; color: #92400e; }
        .status-APPROVED { background: #dcfce7; color: #166534; }
        .status-REJECTED { background: #fee2e2; color: #991b1b; }

        .user-info h3 { margin: 0 0 10px 0; display: flex; align-items: center; gap: 10px; color: var(--forest-green); }
        .info-row { display: flex; align-items: center; gap: 10px; color: #666; margin-bottom: 5px; }

        .details-box {
            background-color: #f9fbf8;
            padding: 20px;
            border-radius: 12px;
            margin-top: 15px;
        }

        .details-box h4 { margin: 0 0 10px 0; color: var(--forest-green); border-bottom: 1px solid #e9edc9; padding-bottom: 5px; }

        .actions { display: flex; gap: 15px; margin-top: 20px; }
        .btn { flex: 1; padding: 12px; border-radius: 8px; border: none; cursor: pointer; font-weight: 600; display: flex; align-items: center; justify-content: center; gap: 10px; transition: 0.2s; }
        .btn-approve { width:100%; background:white; color: black; border: 2px solid green; padding:10px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px; }
        .btn-approve:hover { background-color: #95b44c; }
        .btn-reject { width:100%; background:white; color: black; border: 2px solid red; padding:10px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; margin-top:10px;}
        .btn-reject:hover { background-color: #fff1f3; }
        .btn-close { background-color: transparent; border: 1.5px solid #e47d94; color: black; }

        /* Modal Layout */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0; top: 0;
            width: 100%; height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }
        .modal-content {
            background-color: #fff;
            margin: 5% auto;
            padding: 30px;
            border-radius: 14px;
            max-width: 700px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid var(--sage-green);
            padding-bottom: 15px;
            margin-bottom: 20px;
        }
        .modal-header h3 { margin: 0; color: var(--forest-green); }
        .close-modal { font-size: 1.5rem; cursor: pointer; color: #aaa; }
        .close-modal:hover { color: #333; }
        
        .modal-section { margin-bottom: 20px; }
        .modal-section h4 { color: var(--dark-pink); margin-bottom: 8px; border-bottom: 1px dashed #eee; padding-bottom: 3px; }
        .modal-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 10px; }
        .modal-field { background: #fdfdf5; padding: 10px; border-radius: 6px; border: 1px solid #f0f2ea; }
        .modal-field label { font-size: 0.85rem; color: black; font-weight: bold; display: block; margin-bottom: 3px; }
        .modal-field span { font-size: 0.95rem; color: #333; }
        .full-width-field { grid-column: span 2; }
    </style>
</head>
<body>

<div class="container">
    <header>
        <div>
            <h1 style="margin:0; color: var(--forest-green);">Katzen Cat Sanctuary</h1>
            <small>Welcome, <%= session.getAttribute("username") %></small>
        </div>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn" style="text-decoration:none; color:inherit; border:1px solid #ccc; padding:5px 10px; border-radius:5px;"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

    <nav id="mainNav">
                <a href="${pageContext.request.contextPath}/managerOverview">
                    <i class="fa-solid fa-chart-pie"></i> Home</a>
                <a href="${pageContext.request.contextPath}/managerSurrenderingServlet" >
                    <i class="fa-solid fa-flag"></i> Surrender</a>
                <a href="${pageContext.request.contextPath}/managerAdoptionServlet">
                    <i class="fa-solid fa-paw"></i> Adopt</a>
                <a href="${pageContext.request.contextPath}/managerVolunteerServlet" class="active">
                    <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
                <a href="${pageContext.request.contextPath}/managerDonation">
                    <i class="${pageContext.request.contextPath}/fa-solid fa-hand-holding-dollar"></i> Donate</a>
                <a href="${pageContext.request.contextPath}/userProfileServlet"> 
                    <i class ="fas fa-user-circle"></i> Profile </a>
            </nav>

    <h2>Volunteer Applications</h2>
    <p style="color: #666;">Review and approve or reject volunteer applications (Click any application card to see full profile answers)</p>

    <%
        List<volunteerApplication> apps = (List<volunteerApplication>) request.getAttribute("volunteerApps");
        if (apps != null && !apps.isEmpty()) {
            for (volunteerApplication app : apps) {
    %>
        <div class="app-card" onclick="openDetails(<%= app.getVolunteerID() %>)">
            <span class="status-badge status-<%= app.getStatus() %>"><%= app.getStatus() %></span>
            
            <div class="user-info">
                <h3><i class="fa-regular fa-user" style="color: #ccc;"></i> <%= app.getUser().getFullname() %></h3>
                <div class="info-row"><i class="fa-regular fa-envelope"></i> <%= app.getUser().getEmail() %></div>
                <div class="info-row"><i class="fa-solid fa-phone"></i> <%= app.getUser().getPhoneNumber() %></div>
            </div>

            <div class="details-box">
                <h4>Preview Data:</h4>
                <p><strong>Availability Summary:</strong> <%= app.getAvailability() %></p>
                <p><strong>Motivation Snippet:</strong> <%= app.getMotivation() != null && app.getMotivation().length() > 60 ? app.getMotivation().substring(0,60) + "..." : app.getMotivation() %></p>
            </div>

            <div id="data-<%= app.getVolunteerID() %>" style="display:none;">
                <div class="modal-section">
                    <h4>Personal Information</h4>
                    <div class="modal-grid">
                        <div class="modal-field">
                            <label>Full Name</label>
                            <span><%= app.getUser().getFullname() %></span>
                        </div>
                        <div class="modal-field">
                            <label>Email Address</label>
                            <span><%= app.getUser().getEmail() %></span>
                        </div>
                        <div class="modal-field">
                            <label>Phone Number</label>
                            <span><%= app.getUser().getPhoneNumber() %></span>
                        </div>
                        <div class="modal-field full-width-field">
                            <label>Home Address</label>
                            <span><%= app.getUser().getAddress() %></span>
                        </div>
                    </div>
                </div>

                <div class="modal-section">
                    <h4>Schedules & Preferences</h4>
                    <div class="modal-grid">
                        <div class="modal-field full-width-field">
                            <label>Availability</label>
                            <span><%= app.getAvailability() %></span>
                        </div>
                        <div class="modal-field full-width-field">
                            <label>Task Interests</label>
                            <span><%= app.getTasks() %></span>
                        </div>
                    </div>
                </div>

                <div class="modal-section">
                    <h4>Experience & Motivation</h4>
                    <div class="modal-grid">
                        <div class="modal-field full-width-field">
                            <label>Previous Volunteer or Animal Care Experience</label>
                            <span><%= (app.getExperience() == null || app.getExperience().trim().isEmpty()) ? "None Specified" : app.getExperience() %></span>
                        </div>
                        <div class="modal-field full-width-field">
                            <label>Special Skills or Interests</label>
                            <span><%= (app.getSkills() == null || app.getSkills().trim().isEmpty()) ? "None Specified" : app.getSkills() %></span>
                        </div>
                        <div class="modal-field full-width-field">
                            <label>Why do you want to volunteer with us?</label>
                            <span><%= app.getMotivation() %></span>
                        </div>
                    </div>
                </div>

                <div class="modal-section">
                    <h4>Emergency Contact Info</h4>
                    <div class="modal-grid">
                        <div class="modal-field">
                            <label>Contact Name</label>
                            <span><%= app.getEmergencyName() %></span>
                        </div>
                        <div class="modal-field">
                            <label>Contact Phone</label>
                            <span><%= app.getEmergencyPhone() %></span>
                        </div>
                    </div>
                </div>
            </div>

            <% if ("PENDING".equals(app.getStatus())) { %>
                <div class="actions" onclick="event.stopPropagation();">
                    <form action="${pageContext.request.contextPath}/managerVolunteerServlet" method="POST" style="flex:1;">
                        <input type="hidden" name="id" value="<%= app.getVolunteerID() %>">
                        <input type="hidden" name="status" value="APPROVED">
                        <button type="submit" class="btn btn-approve">
                            <i class="fa-regular fa-circle-check"></i> Approve
                        </button>
                    </form>
                    
                    <form action="${pageContext.request.contextPath}/managerVolunteerServlet" method="POST" style="flex:1;">
                        <input type="hidden" name="id" value="<%= app.getVolunteerID() %>">
                        <input type="hidden" name="status" value="REJECTED">
                        <button type="submit" class="btn btn-reject">
                            <i class="fa-regular fa-circle-xmark"></i> Reject
                        </button>
                    </form>
                </div>
            <% } %>
        </div>
    <% 
            }
        } else { 
    %>
        <p style="text-align: center; padding: 50px; color: #999;">No volunteer applications found.</p>
    <% } %>
</div>

<div id="detailModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Full Volunteer Application Profile</h3>
            <span class="close-modal" onclick="closeModal()">&times;</span>
        </div>
        <div id="modalBody"></div>
        <button onclick="closeModal()" class="btn btn-close" style="width:100%; margin-top:20px;">Close Profile View</button>
    </div>
</div>

<script>
    function openDetails(id) {
        // Grab hidden internal content element corresponding to ID
        var content = document.getElementById('data-' + id).innerHTML;
        document.getElementById('modalBody').innerHTML = content;
        document.getElementById('detailModal').style.display = 'block';
    }

    function closeModal() {
        document.getElementById('detailModal').style.display = 'none';
    }

    // Close view automatically when clicking backdrop area
    window.onclick = function(event) {
        var modal = document.getElementById('detailModal');
        if (event.target == modal) {
            modal.style.display = 'none';
        }
    }

    document.querySelectorAll('.btn-reject').forEach(button => {
        button.addEventListener('click', function(e) {
            if(!confirm("Are you sure you want to reject this volunteer?")) {
                e.preventDefault();
            }
        });
    });
</script>

</body>
</html>