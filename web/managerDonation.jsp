<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Katzen Cat Sanctuary - Manager Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f3; 
            color: #2d4628;
            margin: 0;
            padding: 24px;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .dashboard-wrapper {
            max-width: 1250px;
            width: 100%;
            margin: 0 auto;
            display: flex;
            flex-direction: column;
            gap: 16px;
            box-sizing: border-box;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 24px;
            background-color: #ffffff;
            border-radius: 12px;
            border: 1px solid #eef2ed;
            box-sizing: border-box;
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
            font-size: 14px;
        }

        nav {
            background-color: #e9edc9; 
            padding: 10px;
            border-radius: 50px;
            display: flex;
            gap: 10px;
            box-sizing: border-box;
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
            color: #1e4620;
        }

        .kpi-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .kpi-card {
            background: #ffffff;
            border: 1px solid #e1e8df;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.02);
        }

        .kpi-title {
            font-size: 16px;
            font-weight: 600;
            color: #2d4628;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
        }

        .kpi-subtitle {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 4px;
        }

        .kpi-value {
            font-size: 24px;
            font-weight: bold;
            color: #111827;
        }

        .content-box {
            background: #ffffff;
            border: 1px solid #e1e8df;
            border-radius: 14px;
            padding: 32px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.02);
            box-sizing: border-box;
        }

        .donation-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
            margin-top: 20px;
        }

        .donation-item {
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #ffffff;
        }

        .donor-details {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .donor-name {
            font-weight: 600;
            font-size: 16px;
            color: #1f2937;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .donation-meta {
            font-size: 14px;
            color: #4b604c;
        }

        .donation-date {
            font-size: 13px;
            color: #9ca3af;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .donation-financials {
            text-align: right;
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 8px;
        }

        .donation-amount {
            font-size: 20px;
            font-weight: bold;
            color: #111827;
        }

        .badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        .badge-one-time {
            background-color: #fefce8;
            color: #854d0e;
            border: 1px solid #fef08a;
        }
        .badge-monthly {
            background-color: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        /* Style rule for the specific item type layout badge */
        .badge-type {
            background-color: #f1f5f9;
            color: #475569;
            border: 1px solid #e2e8f0;
            font-size: 11px;
            max-width: fit-content;
            white-space: nowrap;
        }
    </style>
</head>
<body>

<div class="dashboard-wrapper">

    <header>
        <div>
            <h1 style="margin:0; font-size: 24px;">Katzen Cat Sanctuary </h1>
            <small style="color:#6b7280;">Welcome, fariesyaalieya</small>
        </div>
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
    </header>

            <nav id="mainNav">
                <a href="${pageContext.request.contextPath}/managerOverview" >
                    <i class="fa-solid fa-chart-pie"></i> Home</a>
                <a href="${pageContext.request.contextPath}/managerSurrenderingServlet" >
                    <i class="fa-solid fa-flag"></i> Surrender</a>
                <a href="${pageContext.request.contextPath}/managerAdoptionServlet">
                    <i class="fa-solid fa-paw"></i> Adopt</a>
                <a href="${pageContext.request.contextPath}/managerVolunteerServlet">
                    <i class="fa-solid fa-handshake-angle"></i> Volunteer</a>
                <a href="${pageContext.request.contextPath}/managerDonation" class="active">
                    <i class="fa-solid fa-hand-holding-dollar"></i> Donate</a>
                <a href="${pageContext.request.contextPath}/userProfileServlet"> 
                    <i class ="fas fa-user-circle"></i> Profile </a>
            </nav>

    <div class="kpi-row">
        <div class="kpi-card">
            <div class="kpi-title">
                <i class="fa-solid fa-dollar-sign" style="color: #2e7d32;"></i> Total Donations
            </div>
            <div>
                <div class="kpi-subtitle">This Month</div>
                <div class="kpi-value">
                    RM<%= String.format("%,.0f", (Double)request.getAttribute("totalDonations")) %>
                </div>
            </div>
        </div>

        <div class="kpi-card">
            <div class="kpi-title">
                <i class="fa-solid fa-chart-line" style="color: #0288d1;"></i> Average Donation
            </div>
            <div>
                <div class="kpi-subtitle">Per Donation</div>
                <div class="kpi-value">
                    RM<%= String.format("%,.2f", (Double)request.getAttribute("averageDonation")) %>
                </div>
            </div>
        </div>

        <div class="kpi-card">
            <div class="kpi-title">
                <i class="fa-solid fa-users" style="color: #ed6c02;"></i> Monthly Donors
            </div>
            <div>
                <div class="kpi-subtitle">Recurring Support</div>
                <div class="kpi-value">
                    <%= request.getAttribute("monthlyDonorsCount") %> Donors
                </div>
            </div>
        </div>
    </div>

    <div class="content-box">
        <h3 style="margin: 0 0 4px 0; font-size: 20px;">Recent Donations</h3>
        <p style="color: #6b7280; margin: 0 0 24px 0; font-size: 14px;">Latest donations received by the sanctuary</p>

        <div class="donation-list">
            <% 
                List<Map<String, Object>> list = (List<Map<String, Object>>) request.getAttribute("recentDonations");
                if (list != null && !list.isEmpty()) {
                    for (Map<String, Object> donation : list) {
                        // Extracting full type details (e.g. "Cat Care & Cleaning Supplies" or "Monthly Donation")
                        String fullDonationType = (String) donation.get("donationType");
                        if (fullDonationType == null) {
                            fullDonationType = "Monetary Donation";
                        }
                        
                        // Dynamically fall back clean check parameters tracking frequency 
                        boolean isMonthly = fullDonationType.toLowerCase().contains("monthly");
            %> 
                <div class="donation-item">
                    <div class="donor-details">
                        <div class="donor-name">
                            <i class="fa-regular fa-user" style="color: #9ca3af; font-size: 14px;"></i>
                            <%= donation.get("donorName") %>
                        </div>
                        <div class="donation-meta">
                            Message: <%= donation.get("personalMessage") != null && !((String)donation.get("personalMessage")).trim().isEmpty() ? donation.get("personalMessage") : "General support" %>
                        </div>
                        <div class="donation-date">
                            <i class="fa-regular fa-calendar"></i> <%= donation.get("donationDate") %>
                        </div>
                    </div>
                    
                    <div class="donation-financials">
                        <div class="donation-amount">RM<%= String.format("%,.0f", (Double)donation.get("amount")) %></div>
                        
                        <span class="badge badge-type">
                            <i class="fa-solid fa-box-archive" style="font-size: 10px; margin-right: 4px;"></i> <%= fullDonationType %>
                        </span>
                        
                        <span class="badge <%= isMonthly ? "badge-monthly" : "badge-one-time" %>">
                            <%= isMonthly ? "Monthly" : "One-time" %>
                        </span>
                    </div>
                </div>
            <% 
                    }
                } else {
            %>
                <p style="color: #9ca3af; text-align: center; padding: 40px 0;">No history logs found inside your database donation table.</p>
            <% 
                }
            %>
        </div>
    </div>

</div>

</body>
</html>