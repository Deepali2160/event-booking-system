<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.eventbooking.model.Event" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Admin Dashboard</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Chart.js for analytics -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            overflow-x: hidden;
        }

        /* Animated background orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.4;
            z-index: 0;
            pointer-events: none;
        }
        .orb-1 {
            width: 400px;
            height: 400px;
            background: #a855f7;
            top: -100px;
            left: -100px;
            animation: floatOrb 8s ease-in-out infinite;
        }
        .orb-2 {
            width: 500px;
            height: 500px;
            background: #ec4899;
            bottom: -150px;
            right: -100px;
            animation: floatOrb 10s ease-in-out infinite reverse;
        }
        .orb-3 {
            width: 300px;
            height: 300px;
            background: #06b6d4;
            top: 40%;
            right: 10%;
            opacity: 0.15;
            animation: floatOrb 12s ease-in-out infinite;
        }

        @keyframes floatOrb {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 30px); }
        }

        /* Navbar */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(10, 10, 42, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px 0;
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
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
            background: linear-gradient(135deg, #a855f7, #ec4899);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            font-size: 26px;
        }

        .admin-badge {
            background: rgba(168, 85, 247, 0.2);
            padding: 6px 14px;
            border-radius: 40px;
            font-size: 12px;
            color: #c084fc;
            border: 1px solid rgba(168, 85, 247, 0.3);
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-link {
            color: #cbd5e1;
            text-decoration: none;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: 40px;
        }

        .nav-link:hover {
            color: #c084fc;
            background: rgba(168, 85, 247, 0.1);
        }

        .nav-link.active {
            color: #c084fc;
            background: rgba(168, 85, 247, 0.15);
            border: 1px solid rgba(168, 85, 247, 0.3);
        }

        .logout-btn {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid rgba(239, 68, 68, 0.3);
            padding: 8px 20px;
            border-radius: 40px;
            color: #fecaca;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logout-btn:hover {
            background: rgba(239, 68, 68, 0.3);
            transform: translateY(-2px);
        }

        /* Main container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 40px;
            position: relative;
            z-index: 2;
        }

        /* Welcome Section */
        .welcome-section {
            margin-bottom: 40px;
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .welcome-section h1 {
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #c084fc);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 8px;
        }

        .welcome-section p {
            color: #94a3b8;
            font-size: 16px;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: rgba(20, 20, 60, 0.45);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s;
            animation: fadeInUp 0.6s ease-out;
            animation-fill-mode: both;
        }

        .stat-card:nth-child(1) { animation-delay: 0.1s; }
        .stat-card:nth-child(2) { animation-delay: 0.2s; }
        .stat-card:nth-child(3) { animation-delay: 0.3s; }
        .stat-card:nth-child(4) { animation-delay: 0.4s; }

        .stat-card:hover {
            transform: translateY(-5px);
            border-color: rgba(168, 85, 247, 0.3);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            background: rgba(168, 85, 247, 0.15);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
        }

        .stat-icon i {
            font-size: 28px;
            color: #c084fc;
        }

        .stat-value {
            font-size: 36px;
            font-weight: 800;
            color: white;
            margin-bottom: 8px;
        }

        .stat-label {
            color: #94a3b8;
            font-size: 14px;
            font-weight: 500;
        }

        .stat-trend {
            margin-top: 12px;
            font-size: 12px;
            color: #10b981;
        }

        /* Charts Section */
        .charts-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .chart-card {
            background: rgba(20, 20, 60, 0.45);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s;
        }

        .chart-card:hover {
            border-color: rgba(168, 85, 247, 0.3);
        }

        .chart-title {
            font-size: 18px;
            font-weight: 600;
            color: white;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .chart-title i {
            color: #c084fc;
        }

        canvas {
            max-height: 300px;
        }

        /* Quick Actions */
        .quick-actions {
            display: flex;
            gap: 16px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }

        .action-btn {
            padding: 14px 28px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 16px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        .action-btn.secondary {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .action-btn.secondary:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        /* Recent Events Table */
        .events-section {
            background: rgba(20, 20, 60, 0.45);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            overflow-x: auto;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .section-header h3 {
            font-size: 20px;
            font-weight: 600;
            color: white;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .view-all {
            color: #c084fc;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.2s;
        }

        .view-all:hover {
            text-decoration: underline;
        }

        .events-table {
            width: 100%;
            border-collapse: collapse;
        }

        .events-table th {
            text-align: left;
            padding: 16px 12px;
            color: #94a3b8;
            font-weight: 500;
            font-size: 13px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .events-table td {
            padding: 16px 12px;
            color: #cbd5e1;
            font-size: 14px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .events-table tr:hover {
            background: rgba(168, 85, 247, 0.05);
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-upcoming {
            background: rgba(16, 185, 129, 0.2);
            color: #10b981;
        }

        .status-ongoing {
            background: rgba(245, 158, 11, 0.2);
            color: #f59e0b;
        }

        .status-completed {
            background: rgba(107, 114, 128, 0.2);
            color: #9ca3af;
        }

        .action-icons {
            display: flex;
            gap: 12px;
        }

        .action-icons i {
            cursor: pointer;
            transition: color 0.2s;
            font-size: 16px;
        }

        .action-icons .edit { color: #c084fc; }
        .action-icons .delete { color: #ef4444; }
        .action-icons .view { color: #06b6d4; }

        .action-icons i:hover {
            opacity: 0.8;
            transform: scale(1.1);
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #94a3b8;
        }

        .empty-state i {
            font-size: 64px;
            margin-bottom: 16px;
            opacity: 0.5;
        }

        @media (max-width: 768px) {
            .main-container {
                padding: 20px;
            }
            .stats-grid {
                grid-template-columns: 1fr;
            }
            .charts-section {
                grid-template-columns: 1fr;
            }
            .welcome-section h1 {
                font-size: 24px;
            }
            .nav-container {
                padding: 0 20px;
            }
        }
    </style>
</head>
<body>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-calendar-star"></i>
                EventSphere
                <span class="admin-badge"><i class="fas fa-shield-alt"></i> Admin</span>
            </div>
            <div class="nav-links">
                <a href="#" class="nav-link active"><i class="fas fa-chart-line"></i> Dashboard</a>
                <a href="<%= request.getContextPath() %>/views/addEvent.jsp" class="nav-link"><i class="fas fa-plus-circle"></i> Add Event</a>
                <a href="<%= request.getContextPath() %>/events" class="nav-link"><i class="fas fa-calendar"></i> View Events</a>
                <button class="logout-btn" onclick="logout()"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
    </nav>

    <div class="main-container">

        <!-- Welcome -->
        <div class="welcome-section">
            <h1>Welcome back, Admin!</h1>
            <p>Here's what's happening with your events today.</p>
        </div>

        <!-- Stats Cards -->
        <div class="stats-grid">

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div class="stat-value">${totalEvents}</div>
                <div class="stat-label">Total Events</div>
                <div class="stat-trend"><i class="fas fa-arrow-up"></i> +12% from last month</div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-value">${totalBookings}</div>
                <div class="stat-label">Total Bookings</div>
                <div class="stat-trend"><i class="fas fa-arrow-up"></i> +8% from last month</div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-ticket-alt"></i>
                </div>
                <div class="stat-value">₹${totalRevenue}</div>
                <div class="stat-label">Total Revenue</div>
                <div class="stat-trend"><i class="fas fa-arrow-up"></i> +23% from last month</div>
            </div>

        </div>

        <!-- Charts -->
        <div class="charts-section">

            <div class="chart-card">
                <div class="chart-title">
                    <i class="fas fa-chart-line"></i>
                    Booking Trends (Last 6 Months)
                </div>
                <canvas id="bookingTrendsChart"></canvas>
            </div>

            <div class="chart-card">
                <div class="chart-title">
                    <i class="fas fa-chart-pie"></i>
                    Events by Category
                </div>
                <canvas id="categoryChart"></canvas>
            </div>

        </div>

        <!-- Quick Actions -->
        <div class="quick-actions">
            <a href="<%= request.getContextPath() %>/views/addEvent.jsp" class="action-btn">
                <i class="fas fa-plus-circle"></i> Create New Event
            </a>

            <a href="<%= request.getContextPath() %>/events" class="action-btn secondary">
                <i class="fas fa-calendar"></i> View All Events
            </a>

            <button class="action-btn secondary" onclick="exportReport()">
                <i class="fas fa-download"></i> Export Report
            </button>
        </div>

        <!-- Recent Events -->
        <div class="events-section">

            <div class="section-header">
                <h3><i class="fas fa-clock"></i> Recent Events</h3>
                <a href="<%= request.getContextPath() %>/events" class="view-all">
                    View All <i class="fas fa-arrow-right"></i>
                </a>
            </div>

            <table class="events-table">
                <thead>
                    <tr>
                        <th>Event Name</th>
                        <th>Category</th>
                        <th>Date</th>
                        <th>Capacity</th>
                        <th>Booked</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <c:choose>

                        <c:when test="${not empty eventList}">
                            <c:forEach var="event" items="${eventList}">
                                <tr>
                                    <td><strong>${event.name}</strong></td>
                                    <td>${event.category}</td>
                                    <td>${event.startDate}</td>
                                    <td>${event.maxSlots}</td>
                                    <td>${event.bookedSlots}</td>

                                    <td>
                                        <span class="status-badge
                                            ${event.status == 'upcoming' ? 'status-upcoming' :
                                              event.status == 'ongoing' ? 'status-ongoing' :
                                              'status-completed'}">
                                            ${event.status}
                                        </span>
                                    </td>

                                    <td class="action-icons">
                                        <a href="${pageContext.request.contextPath}/editEvent?id=${event.id}">
                                            <i class="fas fa-edit edit"></i>
                                        </a>

                                        <a href="${pageContext.request.contextPath}/deleteEvent?id=${event.id}"
                                           onclick="return confirm('Delete this event?')">
                                            <i class="fas fa-trash-alt delete"></i>
                                        </a>

                                        <a href="${pageContext.request.contextPath}/eventDetails?id=${event.id}">
                                            <i class="fas fa-eye view"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="7">
                                    <div class="empty-state">
                                        <i class="fas fa-calendar-times"></i>
                                        <p>No events found. Click "Create New Event" to get started.</p>
                                    </div>
                                </td>
                            </tr>
                        </c:otherwise>

                    </c:choose>
                </tbody>
            </table>

        </div>
    </div>

    <script>
        var contextPath = "<%= request.getContextPath() %>";

        // Charts (unchanged)
        var bookingCtx = document.getElementById('bookingTrendsChart').getContext('2d');
        var bookingChart = new Chart(bookingCtx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                datasets: [{
                    label: 'Bookings',
                    data: [120, 190, 310, 450, 580, 720],
                    borderColor: '#a855f7',
                    backgroundColor: 'rgba(168, 85, 247, 0.1)',
                    tension: 0.4,
                    fill: true
                }]
            },
            options: { responsive: true }
        });

        var categoryCtx = document.getElementById('categoryChart').getContext('2d');
        var categoryChart = new Chart(categoryCtx, {
            type: 'doughnut',
            data: {
                labels: ['Music', 'Tech', 'Sports'],
                datasets: [{
                    data: [45, 35, 20],
                    backgroundColor: ['#a855f7', '#ec4899', '#06b6d4']
                }]
            },
            options: { responsive: true }
        });

        function editEvent(id) {
            window.location.href = contextPath + '/editEvent?id=' + id;
        }

        function deleteEvent(id) {
            if (confirm('Are you sure you want to delete this event?')) {
                window.location.href = contextPath + '/deleteEvent?id=' + id;
            }
        }

        function viewEvent(id) {
            window.location.href = contextPath + '/eventDetails?id=' + id;
        }

        function exportReport() {
            alert("Export feature can be connected to backend CSV download.");
        }

        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = contextPath + '/logout';
            }
        }

        console.log("Admin Dashboard Loaded");
    </script>

</body>
</html>