<%@page import="java.util.List"%>
<%@page import="model.adoption"%>
<%@page import="model.user" %>
<%@page import="model.cat" %>
<%@page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manager - Adoption Applications</title>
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
            --light-cream: #fdfdf5;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-cream);
            color: var(--text-dark);
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 1250px;
            margin: 30px auto;
            background-color: white;
            border-radius: 14px;
            padding: 30px;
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
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .app-table-container {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        table { width: 100%; border-collapse: collapse; }
        th {
            background-color: #fff5f2;
            padding: 18px;
            text-align: left;
            color: #333;
            border-bottom: 2px solid #f0f0f0;
        }

        td { padding: 15px 18px; border-bottom: 1px solid #f9f9f9; vertical-align: middle; }
        .applicant-cell { cursor: pointer; }
        .name-bold { font-weight: 700; display: block; color: #1a1a1a; }
        .sub-text { font-size: 0.85rem; color: #888; }

        .badge { padding: 6px 14px; border-radius: 20px; font-weight: 500; font-size: 0.9rem; }
        .PENDING { background-color: #fef3c7; color: #92400e; }
        .APPROVED { background-color: #d1fae5; color: #065f46; }
        .REJECTED { background-color: #fee2e2; color: #991b1b; }

        .action-group { display: flex; gap: 15px; align-items: center; }
        .action-btn { background: none; border: none; cursor: pointer; font-size: 1.1rem; }
        .view-btn { color: var(--pink); }
        .check-btn { color: #28a745; }
        .cross-btn { color: #dc3545; }

        .modal { 
            display: none; position: fixed; z-index: 1000; left: 0; top: 0; 
            width: 100%; height: 100%; background: rgba(0,0,0,0.4); 
        }
        .modal-content { 
    background: white; 
    margin: 5% auto; 
    padding: 30px; 
    border-radius: 15px; 
    width: 550px; 
    box-shadow: 0 5px 30px rgba(0,0,0,0.2); 
    
    /* ADD THESE THREE LINES TO ENABLE SCROLLING */
    max-height: 75vh;          /* Caps the height at 75% of the viewport height */
    overflow-y: auto;          /* Adds a vertical scrollbar automatically if content overflows */
    box-sizing: border-box;    /* Ensures padding doesn't mess with the height calculation */
}
        .detail-row { margin-bottom: 12px; padding-bottom: 8px; border-bottom: 1px solid #eee; }
        .detail-row b { color:black; display: inline-block; width: 140px; }
    </style>
</head>
<body>

<header>
    <div>
        <h1 style="margin:0">Katzen Cat Sanctuary</h1>
        <small>Welcome, ${username}</small>
    </div>
    <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
</header>

<nav id="mainNav">
    <a href="${pageContext.request.contextPath}/managerOverview"><i class="fa-solid fa-chart-pie"></i> Home</a>
    <a href="${pageContext.request.contextPath}/managerSurrenderingServlet"><i class="fa-solid fa-flag"></i> Surrender</a>
    <a href="${pageContext.request.contextPath}/managerAdoptionServlet" class="active"><i class="fa-solid fa-paw"></i> Adopt</a>
    <a href="${pageContext.request.contextPath}/managerVolunteerServlet"><i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
    <a href="${pageContext.request.contextPath}/managerDonation"><i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
    <a href="${pageContext.request.contextPath}/userProfileServlet"><i class="fas fa-user-circle"></i> Profile</a>
    
</nav>

<div class="container">
    <h3>Adoption Applications</h3>

    <div class="app-table-container">
        <table>
            <thead>
                <tr>
                    <th>Applicant</th>
                    <th>Cat Name</th>
                    <th>Home Type</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
    <% 
        List<adoption> apps = (List<adoption>) request.getAttribute("adoptionApps");
        if (apps != null && !apps.isEmpty()) {
            for (adoption app : apps) {
    %>
    <tr>
        <td class="applicant-cell" onclick="openDetails('<%= app.getAdoptionID() %>')">
            <span class="name-bold"><%= app.getUser() != null ? app.getUser().getFullname() : "Unknown" %></span>
            <span class="sub-text"><%= app.getUser() != null ? app.getUser().getPhoneNumber() : "N/A" %></span>
        </td>
        <td><b><%= app.getCat() != null ? app.getCat().getCatName() : "Unknown Cat" %></b></td>
        <td><%= app.getLivingSpace() %></td>
        <td>
            <span class="badge <%= app.getAdoptionStatus().toUpperCase() %>">
                <%= app.getAdoptionStatus() %>
            </span>
        </td>
        <td>
            <div class="action-group">
                <button class="action-btn view-btn" onclick="openDetails('<%= app.getAdoptionID() %>')" title="View Details">
                    <i class="fa-regular fa-eye"></i>
                </button>

                <% if(app.getAdoptionStatus().equalsIgnoreCase("PENDING")) { %>
                <form action="${pageContext.request.contextPath}/managerAdoptionActionServlet" method="POST" style="display:inline;">
                    <input type="hidden" name="adoptionID" value="<%= app.getAdoptionID() %>">
                    <input type="hidden" name="action" value="APPROVED">
                    <button type="submit" class="action-btn check-btn" onclick="return confirm('Approve adoption?')">
                        <i class="fa-solid fa-check"></i>
                    </button>
                </form>

                <form action="${pageContext.request.contextPath}/managerAdoptionActionServlet" method="POST" style="display:inline;">
                    <input type="hidden" name="adoptionID" value="<%= app.getAdoptionID() %>">
                    <input type="hidden" name="action" value="REJECTED">
                    <button type="submit" class="action-btn cross-btn" onclick="return confirm('Reject adoption?')">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </form>
                <% } %>
            </div>
        </td>

        <%-- FIXED: Safe alternative. Keeps hidden templates perfectly structured inside the row --%>
        <td style="color:black; display: none;">
            <div style="color: black;" id="data-<%= app.getAdoptionID() %>">
                <h3 style="color: black; border-bottom: 1px solid #eee; padding-bottom:10px; margin-top:0;">
                    Application #<%= app.getAdoptionID() %>
                </h3>
                <div class="detail-row"><b>Cat:</b> <%= app.getCat() != null ? app.getCat().getCatName() : "Unknown" %></div>
                <div class="detail-row"><b>Applicant:</b> <%= app.getUser() != null ? app.getUser().getFullname() : "Unknown" %></div>
                <div class="detail-row"><b>Phone:</b> <%= app.getUser() != null ? app.getUser().getPhoneNumber() : "N/A" %></div>
                <div class="detail-row"><b>Living Space:</b> <%= app.getLivingSpace() %></div>
                <div class="detail-row"><b>Experience:</b> <%= app.getExperience() %></div>
                <div class="detail-row"><b>Household:</b> <%= app.getHouseholdComposition() %></div>
                <div class="detail-row"><b>Current Pets:</b> <%= app.getOtherPets() %></div>
                <div class="detail-row"><b>Previous Pets:</b> <%= app.getPreviousPets() %></div>
                <div class="detail-row"><b>Address:</b> <%= app.getUser() != null ? app.getUser().getAddress() : "N/A" %></div>
                <div class="detail-row">
                    <b>Reason:</b> 
                    <p style="background:#f9f9f9; padding:10px; border-radius:5px; margin: 5px 0 0 0;"><%= app.getAdoptionReason() %></p>
                </div>
            </div>
        </td>
    </tr>
    <% 
            }
        } else { 
    %>
    <tr>
        <td colspan="5" style="text-align:center; padding:30px; color:#888;">No adoption applications found.</td>
    </tr>
    <% } %>
</tbody>
        </table>
    </div>
</div>

<div id="detailModal" class="modal">
    <div class="modal-content">
        <span onclick="closeModal()" style="float:right; cursor:pointer; font-size: 1.5rem;">&times;</span>
        <h3 style="color: var(--darkest-pink); margin-bottom: 20px;">Application Details</h3>
        <div id="modalBody"></div>
        <button onclick="closeModal()" class="logout-btn" style="width:100%; justify-content:center; margin-top:20px; cursor:pointer;">Close</button>
    </div>
</div>

<script>
    function openDetails(id) {
        var content = document.getElementById('data-' + id).innerHTML;
        document.getElementById('modalBody').innerHTML = content;
        document.getElementById('detailModal').style.display = 'block';
    }
    function closeModal() {
        document.getElementById('detailModal').style.display = 'none';
    }
    window.onclick = function(event) {
        if (event.target == document.getElementById('detailModal')) closeModal();
    }
</script>

</body>
</html>