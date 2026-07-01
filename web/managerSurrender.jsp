<%@page import="java.util.List"%>
<%@page import="model.surrenderingApplication"%>
<%@page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manager - Surrender Applications</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style/managerSurrender.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
            :root {
            --darkest-pink:#e47d94;
            --dark-pink:#e47d94;
            --pink:#ed9da7;
            --soft-pink:#f3bfc3;
            --light-pink:#f7dadb
        }
        body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #fdfdf5; /* Light cream background */
                color: #2d4628; /* Dark forest green text */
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

            /* Header & Logout */
            header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }

            .logo-section {
                display: flex;
                align-items: center;
                gap: 10px;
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
            table {
                width: 100%;
                border-collapse: collapse;
                background-color: white;
            }
            th {
                background-color: #fff5f2; /* Light peach/pink header */
                padding: 18px;
                text-align: left;
                font-weight: 600;
                color: #333;
                border-bottom: 2px solid #f0f0f0;
            }
            td {
                padding: 15px 18px;
                border-bottom: 1px solid #f9f9f9;
                vertical-align: middle;
            }
            .applicant-cell { 
                cursor: pointer;
                max-height: 80hv;
                overflow-y: auto;
                
            }
            .name-bold { font-weight: 700; display: block; color: #1a1a1a; }
            .email-sub { font-size: 0.85rem; color: #888; }

            /* Status Badge */
            .badge-pending {
                background-color: #fef3c7;
                color: #92400e;
                padding: 6px 14px;
                border-radius: 20px;
                font-weight: 500;
                font-size: 0.9rem;
                
            }
            .badge-approved {
                background-color: #d1fae5;
                color: #065f46;
                padding: 6px 14px;
                border-radius: 20px;
                font-weight: 500;
                font-size: 0.9rem;
            }

            .badge-rejected {
                background-color: #fee2e2;
                color: #991b1b;
                padding: 6px 14px;
                border-radius: 20px;
                font-weight: 500;
                font-size: 0.9rem;
            }

            /* Action Icons */
            .action-group {
                display: flex;
                gap: 15px;
                align-items: center;
            }
            
            .action-btn { 
                background: none;
                border: none;
                cursor: pointer;
                font-size: 1.1rem;
                padding: 0;
            }
            
            .view-btn { 
                color: #f3bfc3;
            } /* Pink eye */
            .check-btn {
                color: #28a745;
            } /* Green check */
            .cross-btn {
                color: #dc3545;
            } /* Red X */

            /* Modal for Details */
            .modal { 
                display: none;
                position: fixed;
                z-index: 100;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                background: rgba(0,0,0,0.4);
            }
            .modal-content { 
                background: white;
                margin: 10% auto;
                padding: 25px;
                border-radius: 12px;
                width: 50%;
                box-shadow: 0 5px 30px rgba(0,0,0,0.2);
                max-height: 80hv;
                overflow-y: auto;
                z-index: auto;
            }
        </style>
    </head>
    <body>
        <header>
            <div>
                <h1 style="margin:0">Katzen Cat Sanctuary</h1>
                <small>Welcome, ${username}</small>
            </div>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn">Logout</a>
        </header>

        <nav id="mainNav">
                <a href="${pageContext.request.contextPath}/managerOverview" class="active">
                    <i class="fa-solid fa-chart-pie"></i> Home</a>
                <a href="${pageContext.request.contextPath}/managerSurrenderingServlet" >
                    <i class="fa-solid fa-flag"></i> Surrender</a>
                <a href="${pageContext.request.contextPath}/managerAdoptionServlet">
                    <i class="fa-solid fa-paw"></i> Adopt</a>
                <a href="${pageContext.request.contextPath}/managerVolunteerServlet">
                    <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
                <a href="${pageContext.request.contextPath}/managerDonation">
                    <i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
                <a href="${pageContext.request.contextPath}/userProfileServlet"> 
                    <i class ="fas fa-user-circle"></i> Profile </a>
            </nav>
            <div class="container">
                <h3>Surrender Applications</h3>

                <div class="app-table-container">
                    <table>
                        <thead>
                        <tr>
                            <th>Applicant</th>
                            <th>Cat Name</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <% 
                            List<surrenderingApplication> apps = (List<surrenderingApplication>) request.getAttribute("applications");
                            if (apps != null && !apps.isEmpty()) {
                                for (surrenderingApplication app : apps) {
                        %>
                        <tr>
                            <!-- Applicant clickable -->
                            <td class="applicant-cell" onclick="openDetails('<%= app.getSurrenderingID() %>')">
                                <span class="name-bold"><%= app.getFullname() %></span>
                                <span class="email-sub"><%= app.getEmail() %></span>
                            </td>
                            <td><%= app.getCatName() %></td>
                            <td><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(app.getSentTime()) %></td>
                            <td>
                                <span class="
                                <%
                                    String status = app.getApplicationStatus();
                                    if (status.equalsIgnoreCase("PENDING")) {
                                %> badge-pending 
                                <% } else if (status.equalsIgnoreCase("APPROVED")) { %> 
                                    badge-approved 
                                <% } else if (status.equalsIgnoreCase("REJECTED")) { %> 
                                    badge-rejected 
                                <% } %>
                                ">
                                    <%= status %>
                                </span>
                            </td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn view-btn" onclick="openDetails('<%= app.getSurrenderingID() %>')">
                                        <i class="fa-regular fa-eye"></i>
                                    </button>

                                    <form action="${pageContext.request.contextPath}/managerSurrenderActionServlet" method="POST" style="display:inline;">
                                        <input type="hidden" name="id" value="<%= app.getSurrenderingID() %>">
                                        <input type="hidden" name="action" value="APPROVED">
                                        <button type="submit" class="action-btn check-btn" onclick="return confirm('Approve this application?')">
                                            <i class="fa-solid fa-check"></i>
                                        </button>
                                    </form>

                                    <form action="${pageContext.request.contextPath}/managerSurrenderActionServlet" method="POST" style="display:inline;">
                                        <input type="hidden" name="id" value="<%= app.getSurrenderingID() %>">
                                        <input type="hidden" name="action" value="REJECTED">
                                        <button type="submit" class="action-btn cross-btn" onclick="return confirm('Reject this application?')">
                                            <i class="fa-solid fa-xmark"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr>
                            <td colspan="5" style="text-align:center; padding:30px;">No pending applications.</td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Hidden detail divs -->
            <% if (apps != null && !apps.isEmpty()) { 
                    for (surrenderingApplication app : apps) { %>
                <div id="data-<%= app.getSurrenderingID() %>" style="display:none;">
                    <h3>Application Details</h3>
                    <p><strong>Applicant:</strong> <%= app.getFullname() %></p>
                    <p><strong>Email:</strong> <%= app.getEmail() %> </p>
                    <p><strong>Cat Name:</strong> <%= app.getCatName() %></p>
                    <p><strong>Breed:</strong> <%= app.getBreed() %> | <strong>Age:</strong> <%= app.getCatAge() %></p>
                    <p><strong>Reason:</strong> <%= app.getReason() %></p>
                    <p><strong>Health:</strong> <%= app.getHealthCondition() %></p>
                    <p><strong>Contact:</strong> <%= app.getPhoneNumber() %></p>
                    <p><strong>Address:</strong> <%= app.getAddress() %></p>
                    <p><strong>Application Date:</strong> <%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(app.getSentTime()) %></p>
                    <p><strong>Status:</strong> Pending</p>
                </div>
            <% } } %>
            <div id="detailModal" class="modal">
                <div class="modal-content">
                    <span onclick="closeModal()" style="float:right; cursor:pointer; font-size: 1.5rem;">&times;</span>
                    <div id="modalBody"></div>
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