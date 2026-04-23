<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.eventbooking.model.Booking" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null) role = "user";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - My Bookings</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0a0a2a 0%, #1a1a4a 50%, #2a1a5a 100%);
            min-height: 100vh;
            position: relative;
        }

        /* Animated background */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.3;
            pointer-events: none;
        }
        .orb-1 { width: 400px; height: 400px; background: #a855f7; top: -100px; left: -100px; animation: float 8s infinite; }
        .orb-2 { width: 500px; height: 500px; background: #ec4899; bottom: -150px; right: -100px; animation: float 10s infinite reverse; }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 30px); }
        }

        /* Navbar */
        .navbar {
            background: rgba(10, 10, 42, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px 40px;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #c084fc);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo i {
            color: #a855f7;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-link {
            color: #e2e8f0;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 8px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        .nav-link:hover, .nav-link.active {
            background: rgba(168, 85, 247, 0.2);
            color: #d8b4fe;
        }

        .logout-btn {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid rgba(239, 68, 68, 0.3);
            padding: 8px 20px;
            border-radius: 8px;
            color: #fecaca;
            cursor: pointer;
            transition: all 0.2s;
            font-family: 'Inter', sans-serif;
            font-weight: 500;
        }

        .logout-btn:hover {
            background: rgba(239, 68, 68, 0.4);
        }

        /* Main Container */
        .main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        /* Header */
        .page-header {
            margin-bottom: 30px;
            text-align: center;
        }

        .page-header h1 {
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #d8b4fe);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .page-header p {
            color: #cbd5e1;
            font-size: 16px;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: rgba(15, 15, 45, 0.6);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 20px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            border-color: rgba(168, 85, 247, 0.3);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            background: rgba(168, 85, 247, 0.2);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 12px;
        }

        .stat-icon i {
            font-size: 24px;
            color: #d8b4fe;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: white;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #94a3b8;
            font-size: 13px;
        }

        /* Message */
        .msg-success {
            background: rgba(16, 185, 129, 0.15);
            border-left: 3px solid #4ade80;
            padding: 14px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            color: #a7f3d0;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .msg-error {
            background: rgba(239, 68, 68, 0.15);
            border-left: 3px solid #f87171;
            padding: 14px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            color: #fecaca;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Bookings Table */
        .bookings-container {
            background: rgba(15, 15, 45, 0.6);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            overflow: hidden;
        }

        .table-header {
            padding: 20px 24px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .table-header h3 {
            color: white;
            font-size: 18px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .booking-count {
            background: rgba(168, 85, 247, 0.2);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 13px;
            color: #d8b4fe;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 16px 20px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        th {
            color: #d8b4fe;
            font-weight: 600;
            font-size: 14px;
            background: rgba(168, 85, 247, 0.05);
        }

        td {
            color: #e2e8f0;
            font-size: 14px;
        }

        /* Booking Card (Mobile View) */
        .booking-cards {
            display: none;
            padding: 20px;
            gap: 16px;
            flex-direction: column;
        }

        .booking-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            padding: 16px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .booking-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .booking-id {
            font-weight: 600;
            color: #d8b4fe;
            font-size: 13px;
        }

        .event-title {
            font-size: 16px;
            font-weight: 600;
            color: white;
            margin-bottom: 8px;
        }

        .booking-detail {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 13px;
        }

        .detail-label {
            color: #94a3b8;
        }

        .detail-value {
            color: #e2e8f0;
            font-weight: 500;
        }

        .cancel-btn-card {
            margin-top: 12px;
            padding-top: 10px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
        }

        /* Buttons */
        .btn-cancel {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid rgba(239, 68, 68, 0.3);
            padding: 8px 20px;
            border-radius: 8px;
            color: #fecaca;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-cancel:hover {
            background: rgba(239, 68, 68, 0.4);
            transform: translateY(-2px);
        }

        .btn-browse {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            padding: 12px 28px;
            border-radius: 12px;
            color: white;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-browse:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px;
        }

        .empty-state i {
            font-size: 64px;
            color: #a855f7;
            margin-bottom: 20px;
            opacity: 0.6;
        }

        .empty-state p {
            color: #cbd5e1;
            font-size: 16px;
            margin-bottom: 20px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navbar {
                padding: 12px 20px;
            }
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            .table-wrapper {
                display: none;
            }
            .booking-cards {
                display: flex;
            }
        }

        @media (max-width: 480px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-calendar-star"></i>
                EventSphere
            </div>
            <div class="nav-links">
                <% if ("admin".equals(role)) { %>
                    <a href="${pageContext.request.contextPath}/views/adminDashboard.jsp" class="nav-link"><i class="fas fa-chart-line"></i> Dashboard</a>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/events" class="nav-link"><i class="fas fa-calendar"></i> Events</a>
                <% } %>
                <a href="${pageContext.request.contextPath}/myBookings" class="nav-link active"><i class="fas fa-ticket-alt"></i> My Bookings</a>
                <button class="logout-btn" onclick="logout()"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="page-header">
            <h1>
                <i class="fas fa-ticket-alt"></i>
                My Bookings
            </h1>
            <p>View and manage your event tickets</p>
        </div>

        <%
            List<Booking> list = (List<Booking>) request.getAttribute("bookings");
            String msg = request.getParameter("msg");

            // Calculate statistics
            int totalBookings = (list != null) ? list.size() : 0;
        %>

        <!-- Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-ticket-alt"></i>
                </div>
                <div class="stat-value"><%= totalBookings %></div>
                <div class="stat-label">Total Bookings</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div class="stat-value"><%= totalBookings %></div>
                <div class="stat-label">Active Bookings</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-value">Confirmed</div>
                <div class="stat-label">Booking Status</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-heart"></i>
                </div>
                <div class="stat-value">Active</div>
                <div class="stat-label">Account Status</div>
            </div>
        </div>

        <!-- Success/Error Message -->
        <%
            if (msg != null) {
                if (msg.contains("cancelled") || msg.contains("success")) {
        %>
            <div class="msg-success">
                <i class="fas fa-check-circle"></i> <%= msg %>
            </div>
        <%
                } else {
        %>
            <div class="msg-error">
                <i class="fas fa-exclamation-circle"></i> <%= msg %>
            </div>
        <%
                }
            }
        %>

        <div class="bookings-container">
            <div class="table-header">
                <h3>
                    <i class="fas fa-list"></i>
                    Your Booking History
                    <span class="booking-count"><%= totalBookings %> bookings</span>
                </h3>
            </div>

            <%
                if (list != null && !list.isEmpty()) {
            %>

            <!-- Desktop Table View -->
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Event Title</th>
                            <th>Category</th>
                            <th>Booking Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Booking b : list) {
                        %>
                        <tr>
                            <td><strong>#<%= b.getId() %></strong></td>
                            <td><%= b.getEventTitle() %></td>
                            <td><span style="background: rgba(168,85,247,0.2); padding: 4px 10px; border-radius: 20px; font-size: 12px;"><%= b.getEventCategory() %></span></td>
                            <td><%= b.getBookingDate() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/cancelBooking?id=<%= b.getId() %>"
                                   class="btn-cancel"
                                   onclick="return confirmCancel()">
                                    <i class="fas fa-times-circle"></i> Cancel
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

            <!-- Mobile Card View -->
            <div class="booking-cards">
                <% for (Booking b : list) { %>
                <div class="booking-card">
                    <div class="booking-card-header">
                        <span class="booking-id"><i class="fas fa-hashtag"></i> Booking #<%= b.getId() %></span>
                    </div>
                    <div class="event-title"><%= b.getEventTitle() %></div>
                    <div class="booking-detail">
                        <span class="detail-label"><i class="fas fa-tag"></i> Category</span>
                        <span class="detail-value"><%= b.getEventCategory() %></span>
                    </div>
                    <div class="booking-detail">
                        <span class="detail-label"><i class="fas fa-calendar"></i> Booked On</span>
                        <span class="detail-value"><%= b.getBookingDate() %></span>
                    </div>
                    <div class="cancel-btn-card">
                        <a href="${pageContext.request.contextPath}/cancelBooking?id=<%= b.getId() %>"
                           class="btn-cancel"
                           onclick="return confirmCancel()">
                            <i class="fas fa-times-circle"></i> Cancel Booking
                        </a>
                    </div>
                </div>
                <% } %>
            </div>

            <%
                } else {
            %>

            <!-- Empty State -->
            <div class="empty-state">
                <i class="fas fa-calendar-times"></i>
                <p>You haven't booked any events yet.</p>
                <a href="${pageContext.request.contextPath}/events" class="btn-browse">
                    <i class="fas fa-search"></i> Browse Events
                </a>
            </div>

            <%
                }
            %>
        </div>
    </div>

    <script>
        var contextPath = "<%= request.getContextPath() %>";

        function confirmCancel() {
            return confirm('Are you sure you want to cancel this booking? This action cannot be undone.');
        }

        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = contextPath + '/logout';
            }
        }

        console.log("My Bookings Page Loaded - Total Bookings: <%= (list != null) ? list.size() : 0 %>");
    </script>
</body>
</html>